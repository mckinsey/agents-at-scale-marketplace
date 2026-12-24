# executor-openai-responses

> **Not maintained.** Only the [filesystem MCP server](../../mcps/filesystem-mcp-server) is maintained in this marketplace. This item is not maintained and is provided as-is.

An [Ark](https://github.com/mckinsey/agents-at-scale-ark) executor that routes agent queries to the [OpenAI Responses API](https://platform.openai.com/docs/api-reference/responses).

## Why Responses API?

| Feature | Completions executor | This executor |
|---|---|---|
| Built-in tools (web search, file search, …) | ✗ | ✓ |
| Multi-turn efficiency | Resends full history | `previous_response_id` |
| Structured output | Via prompt | Native JSON schema |
| Streaming events | Chunk-level | Tool call + text deltas |

## Configuration

### Model CRD

The agent's `modelRef` must point to a Model CR whose `config.openai` block contains an `apiKey`:

```yaml
apiVersion: ark.mckinsey.com/v1alpha1
kind: Model
metadata:
  name: gpt-4o
spec:
  provider: openai
  config:
    openai:
      apiKey: sk-...          # required
      baseUrl: https://...    # optional — override for proxies / Azure
```

### Built-in tools

Enable OpenAI server-side tools via Agent CR labels:

| Label | Tool |
|---|---|
| `ark.openai.tools/web-search-preview: "true"` | Web search |
| `ark.openai.tools/file-search: "true"` | File search |
| `ark.openai.tools/code-interpreter: "true"` | Code interpreter |
| `ark.openai.tools/computer-use-preview: "true"` | Computer use |

#### Web search user location

Pass location context for web search via Agent CR parameters:

```yaml
spec:
  parameters:
    - name: openai.web-search.country
      value: GB
    - name: openai.web-search.city
      value: London
    - name: openai.web-search.region
      value: London
```

### How `instructions` and `input` map to Agent CR fields

The Responses API separates static context from runtime content:

| Responses API field | Source | Example |
|---|---|---|
| `instructions` | `spec.prompt` on the Agent CR | `"You are an expert web search agent..."` |
| `input` | Query CR / runtime user message | `"ADAM GROOMING BN LTD"` |

The Agent CR holds the **static** configuration. The **runtime query** (what you'd type as a user) is submitted separately via a Query CR and arrives in the executor as `request.userInput.content`.

### Example: web search agent

**Agent CR** (static config — applied once):

```yaml
apiVersion: ark.mckinsey.com/v1alpha1
kind: Agent
metadata:
  name: website-search-agent
  labels:
    ark.openai.tools/web-search-preview: "true"
spec:
  modelRef:
    name: gpt-5-nano-2025-08-07
  executionEngineRef:
    name: executor-openai-responses
  prompt: |
    You are an expert web search agent located in UK.
    Your role is to find the link to the main website of a given company located in UK.
    Return only the link and nothing else. Do not write any comments or explanation.
  parameters:
    - name: openai.web-search.country
      value: GB
    - name: openai.web-search.city
      value: London
    - name: openai.web-search.region
      value: London
```

**Query CR** (runtime input — submitted per request):

```yaml
apiVersion: ark.mckinsey.com/v1alpha1
kind: Query
metadata:
  name: find-adam-grooming
spec:
  agentRef:
    name: website-search-agent
  message: "ADAM GROOMING BN LTD"
```

This maps to the following Responses API call:

```python
client.responses.create(
    model="gpt-5-nano-2025-08-07",
    instructions="You are an expert web search agent located in UK...",
    input="ADAM GROOMING BN LTD",
    tools=[{
        "type": "web_search_preview",
        "user_location": {"type": "approximate", "country": "GB", "city": "London", "region": "London"},
    }],
)
# → https://adamgroomingatelier.com/
```

## Executor UI

This executor serves a built-in chat + file-upload UI at `GET /` on the pod, backed by:

- `POST /chat` — SSE stream of text deltas, with conversation threading via `previous_response_id` saved under `SESSIONS_DIR/<conversationId>/`.
- `POST /chat/reset` — drop the saved `previous_response_id` for a conversation.
- `/v1/files` (POST/GET/DELETE) — OpenAI-compatible Files API. Uploads here can be attached to queries via the `executor-openai-responses.ark.mckinsey.com/file-ids` annotation (a JSON array of file IDs, e.g. `["file-abc123"]`).

### Attaching files to queries

Set the annotation on the Query (or Agent, or ExecutionEngine — Query wins) and the executor passes each ID as an `input_file` content part to the Responses API:

```yaml
apiVersion: ark.mckinsey.com/v1alpha1
kind: Query
metadata:
  annotations:
    executor-openai-responses.ark.mckinsey.com/file-ids: '["file-abc123"]'
spec:
  input: Summarise the attached document.
  target: {type: agent, name: my-responses-agent}
```

File IDs come from this executor's `/v1/files` endpoint or from uploading directly to the OpenAI Files API with the same credentials the agent's Model uses.

### Programmatic use

End-to-end: upload → attach to a Query → read the answer.

```bash
kubectl port-forward svc/executor-openai-responses 8000:8000 &

FILE_ID=$(curl -s -X POST "http://localhost:8000/v1/files?agent=default/my-agent" \
    -F "file=@report.pdf" | jq -r .id)

kubectl apply -f - <<EOF
apiVersion: ark.mckinsey.com/v1alpha1
kind: Query
metadata:
  name: report-summary
  annotations:
    executor-openai-responses.ark.mckinsey.com/file-ids: '["$FILE_ID"]'
spec:
  input: Summarise the attached report.
  target: {type: agent, name: my-agent}
EOF

kubectl wait --for=jsonpath='{.status.phase}'=done query/report-summary --timeout=120s
kubectl get query report-summary -o jsonpath='{.status.response.content}'
```

Or via the `/chat` SSE endpoint (UI shortcut, bypasses the Ark control plane); `file_ids` selects exactly what to attach, omitting it attaches the agent's uploads:

```bash
curl -N -X POST "http://localhost:8000/chat?agent=default/my-agent" \
    -H "Content-Type: application/json" \
    -d '{"message": "Summarise the attached report.", "conversationId": "c1", "file_ids": ["'$FILE_ID'"]}'
```

> Conversation threading uses `previous_response_id`, which OpenAI rejects for Zero Data Retention orgs — the executor returns a clear error, resets the conversation, and a retry runs as a fresh turn.

### Scoping uploads to an agent

All `/v1/files` endpoints accept `?agent=<namespace>/<name>` (or just `<name>`). When set:

- Credentials come from the named agent's `modelRef.config.openai.{apiKey,baseUrl}`, so uploads land in the same OpenAI project the agent's Responses calls use. An agent that fails to resolve is a `400` — there is no silent fallback to the env key.
- `GET /v1/files` only returns files this agent uploaded (a per-agent index lives at `SESSIONS_DIR/file_index.json` on the executor's PVC).

Without `?agent=`, the executor uses the cluster-wide `OPENAI_API_KEY` env var; uploads are indexed under a shared env-mode key and `GET /v1/files` returns only those uploads.

> **IMPORTANT**: by default (`UPLOADED_FILES_ONLY=true`) the file listing only shows files uploaded *through this executor* for the requesting agent. The raw OpenAI Files listing is everything the API key can see — on a shared LLM gateway key that is the entire org's uploads (easily thousands of files belonging to other teams). Set `UPLOADED_FILES_ONLY=false` only if you understand you are exposing the full upstream listing to every UI user. Chat attachment always uses the per-agent uploads regardless of this setting.

Files attach on the turn after upload: the first message carries everything uploaded so far, later uploads attach with the next message of the same conversation (already-sent files are tracked per conversation and not re-attached).

| Env Var | Default | Description |
|---|---|---|
| `OPENAI_API_KEY` | — | Cluster-wide fallback for Files API |
| `OPENAI_BASE_URL` | — | Optional override for the fallback |
| `MAX_UPLOAD_BYTES` | `52428800` (50MB) | Upload size limit (uploads buffer in pod memory) |
| `UPLOADED_FILES_ONLY` | `true` | List only files uploaded through this executor (see IMPORTANT note above). Helm: `--set files.uploadedOnly=false` |
| `SESSIONS_DIR` | `/data/sessions` | Persistence for response IDs, attached-file tracking, and the per-agent file index |

## Deployment

```bash
# Install via Helm
helm install executor-openai-responses ./chart -n default

# Or use DevSpace for local development
devspace deploy
```

## Development

```bash
# Install dependencies
uv sync

# Run tests
uv run pytest

# Run locally
uv run executor-openai-responses
```
