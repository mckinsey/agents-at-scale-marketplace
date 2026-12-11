# Changelog

## [1.0.2](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v1.0.1...v1.0.2) (2026-12-11)


### Bug Fixes

* remediate next Nov-2026 CVEs (XRAY-1201556) — bump to 15.5.29 + tolerate ([#523](https://github.com/mckinsey/agents-at-scale-marketplace/issues/523)) ([5d7ad8c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5d7ad8c574f6707134366f62496def38ba5da9b4))

## [1.0.1](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v1.0.0...v1.0.1) (2026-12-10)


### Bug Fixes

* **deps:** close the Xray advisory batch blocking every PR gate ([#485](https://github.com/mckinsey/agents-at-scale-marketplace/issues/485)) ([1a2c073](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1a2c0732273664f5d519c7ea3e80c6b66a0424be))
* note to say ark-sandbox is not maintained ([#515](https://github.com/mckinsey/agents-at-scale-marketplace/issues/515)) ([9bd27b2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9bd27b2c09131cdba9b5cfabe94a6f095f547953))
* remediate Brotli and newly-flagged Xray dependency CVEs ([#522](https://github.com/mckinsey/agents-at-scale-marketplace/issues/522)) ([0eac711](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0eac711624a3887a6228bb14359791e045345993))

## [1.0.0](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.43...v1.0.0) (2026-09-08)


### ⚠ BREAKING CHANGES

* **scheduler:** maxActiveSandboxes now defaults to 25 instead of 0 (unlimited). Set scheduler.config.maxActiveSandboxes to 0 to restore the previous behaviour.

### Features

* **claude-agent-sdk:** stream tool invocations to the broker ([#408](https://github.com/mckinsey/agents-at-scale-marketplace/issues/408)) ([a36ec51](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a36ec51558b775459092f47f696974517359e1f8))
* **kubernetes-mcp-server:** hold MCP address in an Ark Configuration ([#423](https://github.com/mckinsey/agents-at-scale-marketplace/issues/423)) ([46332d1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/46332d175a43061ced919f5a433bc1da2916f992))


### Bug Fixes

* **claude-agent-sdk:** replace unmanaged network policy with scoped egress allow-list ([#429](https://github.com/mckinsey/agents-at-scale-marketplace/issues/429)) ([e43c063](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e43c063039bfd0681defe3185463b0d4ac0b6899))
* CVE-2026-84394 and CVE-2026-84292 ([#433](https://github.com/mckinsey/agents-at-scale-marketplace/issues/433)) ([6feed72](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6feed72d66cfe6fc01c9fd6b37c83a0b17a1fd67))
* **deps:** bump fast-uri to 3.1.6 for four SSRF and host-confusion CVEs ([#416](https://github.com/mckinsey/agents-at-scale-marketplace/issues/416)) ([c857f14](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c857f14bd2853b09e3fb5205569bbd284c13907a))
* **deps:** bump vulnerable transitive pins in uv locks ([#410](https://github.com/mckinsey/agents-at-scale-marketplace/issues/410)) ([4fac62e](https://github.com/mckinsey/agents-at-scale-marketplace/commit/4fac62e075f2dd39db45b42e791f23ff2e8ed7cf))
* **deps:** pin uuid under form-data2 ([#411](https://github.com/mckinsey/agents-at-scale-marketplace/issues/411)) ([5f6a093](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5f6a0939d9aa6f562333b431a23eebc95b273a6b))
* **docs:** bump sharp to 0.35.4 for libheif CVEs ([#418](https://github.com/mckinsey/agents-at-scale-marketplace/issues/418)) ([1026ac4](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1026ac44ce4e502dd2493097a0719d5eff24aa23))
* **executors:** grant impersonate so Query spec.serviceAccount is honoured ([#432](https://github.com/mckinsey/agents-at-scale-marketplace/issues/432)) ([1bd0643](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1bd064356646aea5fc771ac2bed9380fe55e5874))
* **scheduler:** bound concurrent sandbox creation and default the cap to 25 ([#437](https://github.com/mckinsey/agents-at-scale-marketplace/issues/437)) ([0afdaf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0afdaf0b1d41bc6aed3bc020b4c4f6cd883b5fb6))
* validate conversationId before using it as a session directory path ([#422](https://github.com/mckinsey/agents-at-scale-marketplace/issues/422)) ([71af19e](https://github.com/mckinsey/agents-at-scale-marketplace/commit/71af19e01fb967766a9bb0091124888361856207))

## [0.1.43](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.42...v0.1.43) (2026-08-21)


### Features

* add JFrog Xray dependency and containers scans to CI ([#366](https://github.com/mckinsey/agents-at-scale-marketplace/issues/366)) ([6baaeb6](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6baaeb6023a2e2e24802750ecafe3f3bc216a4c4))
* Add support for mcp tools to openai-responses-executor and update to Companies House mcp ([#342](https://github.com/mckinsey/agents-at-scale-marketplace/issues/342)) ([9bee5e7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9bee5e7d2cecc4f6284a6bd0c9a543ce6260589b))
* Allow extra volumes for claude sdk ([#378](https://github.com/mckinsey/agents-at-scale-marketplace/issues/378)) ([a855239](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a8552392cd23dccd5a8b3f8762e04baba27c76fd))


### Bug Fixes

* **claude-agent-sdk:** suppress parent query status writes for team members ([#401](https://github.com/mckinsey/agents-at-scale-marketplace/issues/401)) ([90d218d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/90d218def39e60c353aa932519e3dd958393cfbe))
* Correct notes for after file-gateway installation ([#385](https://github.com/mckinsey/agents-at-scale-marketplace/issues/385)) ([a3e6017](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a3e601765c81e1aa5529c432b5d983bc030084ef))
* **deps:** resolve ajv and diff advisories in filesystem-mcp-server ([#395](https://github.com/mckinsey/agents-at-scale-marketplace/issues/395)) ([e5feaa2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e5feaa27b4f2b851e3db8e351e17581d1a248c29))
* run unit tests for all components with a tests/ dir ([#367](https://github.com/mckinsey/agents-at-scale-marketplace/issues/367)) ([4453c2d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/4453c2d72dda861471114565f929c5ac970aa67f))

## [0.1.42](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.41...v0.1.42) (2026-08-05)


### Bug Fixes

* **kubernetes-mcp-server:** categorize as mcp in marketplace ([#379](https://github.com/mckinsey/agents-at-scale-marketplace/issues/379)) ([43a8bb5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/43a8bb5296274d6767ff46fe71e9a9f479478865))
* USe correct image for file-gateway MCP ([#381](https://github.com/mckinsey/agents-at-scale-marketplace/issues/381)) ([4de80a0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/4de80a0e3b1aa7e2b18b9d32a8dc48b7e817a0cd))

## [0.1.41](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.40...v0.1.41) (2026-08-05)


### Features

* **argo-make-author:** guide conversation-id/session-id and workflow parameters ([#357](https://github.com/mckinsey/agents-at-scale-marketplace/issues/357)) ([e24e8e7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e24e8e78f23c4a2e1087f1597cb1d105557bca79))
* **argo-make-author:** mention tool query targets in prompt ([#359](https://github.com/mckinsey/agents-at-scale-marketplace/issues/359)) ([aec42e8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aec42e8dc68200e030ba5bcba4e5d64c61db9b23))


### Bug Fixes

* Update versitygw config to use s3 backend ([#356](https://github.com/mckinsey/agents-at-scale-marketplace/issues/356)) ([cc724ce](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc724ce5d772e627956fbe8c11661b40fab60073))

## [0.1.40](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.39...v0.1.40) (2026-07-28)


### Features

* add argo-make-author agent to marketplace ([#328](https://github.com/mckinsey/agents-at-scale-marketplace/issues/328)) ([21d1f5c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/21d1f5c3d855084a89f0d75af42f25f62c50b9b8))
* publish read-only kubernetes-mcp-server as a marketplace mcp ([#327](https://github.com/mckinsey/agents-at-scale-marketplace/issues/327)) ([aebc41f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aebc41f64106cc2b5a9300a378de363c710c2f79))

## [0.1.39](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.38...v0.1.39) (2026-06-30)


### Features

* **cobol-demo:** run modernization workflow end-to-end ([#322](https://github.com/mckinsey/agents-at-scale-marketplace/issues/322)) ([8eda2a7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8eda2a7e1358f7dc83e17614ff9f01634f8008e7))
* max tool calls ([#324](https://github.com/mckinsey/agents-at-scale-marketplace/issues/324)) ([de64d47](https://github.com/mckinsey/agents-at-scale-marketplace/commit/de64d4723b9d754e3497b16609ff97ccff90f6e4))


### Bug Fixes

* workflow session IDs (onboarding + cobol), onboarding RBAC and query polling ([#325](https://github.com/mckinsey/agents-at-scale-marketplace/issues/325)) ([0ed7499](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0ed74991cd4003b8d4dc62b43e47d1d01a3c312b))

## [0.1.38](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.37...v0.1.38) (2026-06-15)


### Features

* file inputs for the OpenAI Responses executor ([#258](https://github.com/mckinsey/agents-at-scale-marketplace/issues/258)) ([fa66686](https://github.com/mckinsey/agents-at-scale-marketplace/commit/fa66686b12e0c5edf011d7231799216e75a3b71d))


### Bug Fixes

* **kyc-onboarding-bundle:** make ensure-output-dirs-script fail loudly ([#283](https://github.com/mckinsey/agents-at-scale-marketplace/issues/283)) ([94cc72c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/94cc72c22c497969043adc571e5ec3ffd9267f8d))
* Noah status ([#291](https://github.com/mckinsey/agents-at-scale-marketplace/issues/291)) ([b73f2dc](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b73f2dc42d255b4078f9c27669013ba9e6c1f1c0))
* **openai-responses:** pin kubernetes&lt;36.0.0 to fix system:anonymous auth failure ([#292](https://github.com/mckinsey/agents-at-scale-marketplace/issues/292)) ([6424bf7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6424bf7f5a37d2df6148ccad5272ec8afd810c6e))

## [0.1.37](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.36...v0.1.37) (2026-05-12)


### Features

* **kyc-onboarding-bundle:** add session and conversation IDs to workflow queries ([#265](https://github.com/mckinsey/agents-at-scale-marketplace/issues/265)) ([03002ae](https://github.com/mckinsey/agents-at-scale-marketplace/commit/03002ae98e474cdb47fdc1744692b36ad49e6593))


### Bug Fixes

* claude sdk proxy context id properly ([#257](https://github.com/mckinsey/agents-at-scale-marketplace/issues/257)) ([69b6303](https://github.com/mckinsey/agents-at-scale-marketplace/commit/69b630303f4add9e133419a52bde89102337c4d3))
* **executors/claude-agent-sdk:** pass Agent CRD prompt to Claude subprocess ([#232](https://github.com/mckinsey/agents-at-scale-marketplace/issues/232)) ([860db08](https://github.com/mckinsey/agents-at-scale-marketplace/commit/860db08a94a79db767366e34ec49ad407aa70c12))
* **kyc-onboarding-bundle:** add pre-upgrade to agent helm hook annotations ([#251](https://github.com/mckinsey/agents-at-scale-marketplace/issues/251)) ([4169d6f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/4169d6f68df3ec687c4645fa6f545fb30ffcde20))
* **kyc-onboarding-bundle:** correct filesystem MCP deployment name and add argo artifact config fix ([#252](https://github.com/mckinsey/agents-at-scale-marketplace/issues/252)) ([360e96b](https://github.com/mckinsey/agents-at-scale-marketplace/commit/360e96b3d316558872e0c7c1e7395f8bdaf8a7ec))
* **kyc-onboarding-bundle:** correct filesystem MCP tool name prefix in agent and workflow templates ([#250](https://github.com/mckinsey/agents-at-scale-marketplace/issues/250)) ([97ef2fa](https://github.com/mckinsey/agents-at-scale-marketplace/commit/97ef2fa88b87114d292287f947ccedc16670fc47))
* **kyc-onboarding-bundle:** resolve pdf-extraction-mcp image tag mismatch between Helm chart and raw manifest ([#254](https://github.com/mckinsey/agents-at-scale-marketplace/issues/254)) ([5f1a220](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5f1a220b6913efe551bd9309c7839eb8b3bd79de))
* Update retry strategy limit ([#269](https://github.com/mckinsey/agents-at-scale-marketplace/issues/269)) ([0aa819d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0aa819dfada8d8636e445398b64ca10fa401efe0))

## [0.1.36](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.35...v0.1.36) (2026-04-24)


### Features

* Add dependabot for ark-sdk ([#241](https://github.com/mckinsey/agents-at-scale-marketplace/issues/241)) ([c1917fd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c1917fd2f579ff931842c2c0f046210d13742d41))
* **demos:** add onboarding-guide-bundle ([#238](https://github.com/mckinsey/agents-at-scale-marketplace/issues/238)) ([2259bb0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/2259bb0763465c66213c8cc0721ef58e0860ee1c))
* **executors:** add broker streaming support to LangChain and Claude… ([#246](https://github.com/mckinsey/agents-at-scale-marketplace/issues/246)) ([7f88c67](https://github.com/mckinsey/agents-at-scale-marketplace/commit/7f88c675e49f93a8820b14af61e8e276fa9f3c79))

## [0.1.35](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.34...v0.1.35) (2026-04-21)


### Bug Fixes

* Force a release and pin version 0.1.60 ([#239](https://github.com/mckinsey/agents-at-scale-marketplace/issues/239)) ([8075149](https://github.com/mckinsey/agents-at-scale-marketplace/commit/807514971d3ce57ce6ad2b6e5975f343694c39d4))

## [0.1.34](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.33...v0.1.34) (2026-04-17)


### Bug Fixes

* **openai-responses:** add Azure OpenAI provider support ([#236](https://github.com/mckinsey/agents-at-scale-marketplace/issues/236)) ([3d59088](https://github.com/mckinsey/agents-at-scale-marketplace/commit/3d590889caaccdbb060858477591d64bbe0adf6f))

## [0.1.33](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.32...v0.1.33) (2026-04-16)


### Features

* **executors/claude-agent-sdk:** add scheduler for sandbox-based session isolation ([#192](https://github.com/mckinsey/agents-at-scale-marketplace/issues/192)) ([33f8521](https://github.com/mckinsey/agents-at-scale-marketplace/commit/33f85217d12c2e8bdeea0c77c880c10a91ecf45e))
* inject credentials into claude code executor ([#227](https://github.com/mckinsey/agents-at-scale-marketplace/issues/227)) ([8dcd562](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8dcd562b4965500075f5914643851450ba350275))


### Bug Fixes

* **demos/cobol-modernization-bundle:** update for Ark compatibility and improve workflow fault tolerance ([#202](https://github.com/mckinsey/agents-at-scale-marketplace/issues/202)) ([cd63cc7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cd63cc7692c0ba904b316cfbf7c1d930f95482c5))

## [0.1.32](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.31...v0.1.32) (2026-04-15)


### Bug Fixes

* Force a release ([#224](https://github.com/mckinsey/agents-at-scale-marketplace/issues/224)) ([db9358d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/db9358de4f54385c4601e6db8e186156e1fd66d1))

## [0.1.31](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.30...v0.1.31) (2026-04-15)


### Bug Fixes

* Use correct version tag ([#221](https://github.com/mckinsey/agents-at-scale-marketplace/issues/221)) ([1455a10](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1455a10dc7abb0e26353c472d450f63f64bd183c))

## [0.1.30](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.29...v0.1.30) (2026-04-15)


### Bug Fixes

* annotation added ([#214](https://github.com/mckinsey/agents-at-scale-marketplace/issues/214)) ([a963fc2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a963fc2ecb7459b7108b467b7fb69b40411233d0))
* Use correct name for mcp filesystem ([#220](https://github.com/mckinsey/agents-at-scale-marketplace/issues/220)) ([af2b4fd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/af2b4fd25002124d09e9f76e4c716dcfc2e44cad))

## [0.1.29](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.28...v0.1.29) (2026-04-15)


### Bug Fixes

* Allow release-please to update all appVersion values ([#217](https://github.com/mckinsey/agents-at-scale-marketplace/issues/217)) ([f23d8e4](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f23d8e4a0ebf728a4e91287d52e1e9ec89f45323))
* company house api key fix ([#212](https://github.com/mckinsey/agents-at-scale-marketplace/issues/212)) ([c7a6aa2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c7a6aa23a454f7aed78aab596b822fea5d9aec15))

## [0.1.28](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.27...v0.1.28) (2026-04-14)


### Features

* marketplace install detection and url discovery ([#196](https://github.com/mckinsey/agents-at-scale-marketplace/issues/196)) ([b016ccf](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b016ccf3203d5895ff7e70b40d349a66bf512bdf))
* OpenAI responses executor ([#179](https://github.com/mckinsey/agents-at-scale-marketplace/issues/179)) ([cb852e1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cb852e11420a5228993e76e4e0c95e45b0a24e5a))
* **openai-responses:** improve example agents and docs ([#211](https://github.com/mckinsey/agents-at-scale-marketplace/issues/211)) ([8826200](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88262007dbe3e231a613c5e8de96af25d535c065))


### Bug Fixes

* use CPU-only PyTorch in speech-mcp-server to reduce build time ([#168](https://github.com/mckinsey/agents-at-scale-marketplace/issues/168)) ([18c30af](https://github.com/mckinsey/agents-at-scale-marketplace/commit/18c30afae7ccbe28ff34891da67729d62bdf0d78))

## [0.1.27](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.26...v0.1.27) (2026-04-03)


### Bug Fixes

* **executors/claude-agent-sdk:** pin dependencies via uv.lock in Docker build ([#190](https://github.com/mckinsey/agents-at-scale-marketplace/issues/190)) ([5e130e0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5e130e0235ea5553a42c973a58d11a9c8795a170))

## [0.1.26](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.25...v0.1.26) (2026-04-02)


### Bug Fixes

* **executors/claude-agent-sdk:** update model reference to claude-sonnet-4-6 ([#188](https://github.com/mckinsey/agents-at-scale-marketplace/issues/188)) ([b17021b](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b17021bd4379a01baafe0e20b90a5b8b5b09d66e))

## [0.1.25](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.24...v0.1.25) (2026-04-02)


### Bug Fixes

* replace local file:// helm refs with OCI registry and pin ark-sdk ([#182](https://github.com/mckinsey/agents-at-scale-marketplace/issues/182)) ([0b3a907](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0b3a907b6118ce0655be024b1b34474a2334b498))

## [0.1.24](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.23...v0.1.24) (2026-03-30)


### Features

* **executor-claude-agent-sdk:** read model config from Model CRD ([#158](https://github.com/mckinsey/agents-at-scale-marketplace/issues/158)) ([df75acb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/df75acb09ef1b57226b38fc857db0c0d566ca697))


### Bug Fixes

* **charts:** bump file-gateway dependency to 0.1.5 in demo bundles ([#151](https://github.com/mckinsey/agents-at-scale-marketplace/issues/151)) ([9859d1d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9859d1d82c9552bd6da5d3177bb0a742513dbb49))
* remove root requirement from versitygw init container ([#155](https://github.com/mckinsey/agents-at-scale-marketplace/issues/155)) ([04952cc](https://github.com/mckinsey/agents-at-scale-marketplace/commit/04952cc21587fb6e8676a50a01ccdb5d631dadce))
* resolve deployment failures for team CRDs and file-gateway dependency             ([#157](https://github.com/mckinsey/agents-at-scale-marketplace/issues/157)) ([d68bdc5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d68bdc58842314de3e877d0b58d118f38a78de78))

## [0.1.23](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.22...v0.1.23) (2026-03-25)


### Features

* **executor-claude-agent-sdk:** add MCP server support ([#150](https://github.com/mckinsey/agents-at-scale-marketplace/issues/150)) ([39caf9e](https://github.com/mckinsey/agents-at-scale-marketplace/commit/39caf9e9aa25b67022d53e8d857b23955ff7a603))
* **executor-claude-agent-sdk:** add native Claude Agent SDK executor ([#146](https://github.com/mckinsey/agents-at-scale-marketplace/issues/146)) ([af4ac81](https://github.com/mckinsey/agents-at-scale-marketplace/commit/af4ac81fb6d78eda5dfafd2461c18c41ac580a8d))
* **executor-langchain:** add RBAC for query extension CRD resolution ([#136](https://github.com/mckinsey/agents-at-scale-marketplace/issues/136)) ([c9f836e](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c9f836e66a37d718f920fd29516b5f18c9caa6bf))
* **executor-langchain:** conversation history management ([#138](https://github.com/mckinsey/agents-at-scale-marketplace/issues/138)) ([b7b4241](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b7b42417cdeb8fc988dace57952b2c5f49a30c21))
* kyc onboarding bundle ([#123](https://github.com/mckinsey/agents-at-scale-marketplace/issues/123)) ([1470e6c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1470e6c14ebd9b28634b8b504962c5d56008248b))


### Bug Fixes

* file gateway name ([#145](https://github.com/mckinsey/agents-at-scale-marketplace/issues/145)) ([e19e994](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e19e994c749ec0e21d512ca0f72fcf1a8caa4bcf))

## [0.1.22](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.21...v0.1.22) (2026-03-11)


### Bug Fixes

* **charts:** update stale subchart dependency versions ([#133](https://github.com/mckinsey/agents-at-scale-marketplace/issues/133)) ([7f229d2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/7f229d2e544a834b99e0cf8e7355e69b2aa7e95d))
* **executor-langchain:** downgrade Python from 3.14 to 3.12 ([#131](https://github.com/mckinsey/agents-at-scale-marketplace/issues/131)) ([ecc353c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/ecc353c9fb0b97702bfa8d7023b2c751a9fe272e))

## [0.1.21](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.20...v0.1.21) (2026-02-26)


### Features

* add cobol-modernization tech demo ([#115](https://github.com/mckinsey/agents-at-scale-marketplace/issues/115)) ([81197c2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/81197c2dfaf6a408f038a7f949acaf3030c4834c))
* Added Namespace condition for Cobol Demo ([#121](https://github.com/mckinsey/agents-at-scale-marketplace/issues/121)) ([799d1a2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/799d1a22c0a505c322d468c58f91e82e06332515))
* kyc demo bundle with agents, teams and charts ([#104](https://github.com/mckinsey/agents-at-scale-marketplace/issues/104)) ([2f7375a](https://github.com/mckinsey/agents-at-scale-marketplace/commit/2f7375a823034a300309a27d4f3c84d3255664b2))
* langchain executor service ([#124](https://github.com/mckinsey/agents-at-scale-marketplace/issues/124)) ([8594e7d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8594e7d1b52e8dd83689eb6d8d445e0cea8b6a32))
* trigger first release filesystem mcp server ([#110](https://github.com/mckinsey/agents-at-scale-marketplace/issues/110)) ([02a0f59](https://github.com/mckinsey/agents-at-scale-marketplace/commit/02a0f59fe12e15bc458c7a4d3554d009927c9de9))


### Bug Fixes

* shorten agent description for Noah ([#114](https://github.com/mckinsey/agents-at-scale-marketplace/issues/114)) ([a6bcab9](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a6bcab9459a14b607b70a2ed59a70be53515e01c))
* update RBAC and service account configurations in KYC demo bundle ([#113](https://github.com/mckinsey/agents-at-scale-marketplace/issues/113)) ([f56a738](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f56a73821a55d7c31646b6c38f104297dca965cf))

## [0.1.20](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.19...v0.1.20) (2026-01-14)


### Features

* add a2a-inspector service ([#79](https://github.com/mckinsey/agents-at-scale-marketplace/issues/79)) ([6ef6b68](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6ef6b68e18a0e16236d1441f32d443a96d4d7d46))
* Add automated release management with Release Please and refactor CI/CD workflows ([#7](https://github.com/mckinsey/agents-at-scale-marketplace/issues/7)) ([a5edde7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a5edde7f937672bc1c45115f46bec049b8e50661))
* Add chart artifact attachment to GitHub Releases ([#49](https://github.com/mckinsey/agents-at-scale-marketplace/issues/49)) ([1c3195d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1c3195d8054ffb535afbb62736460dbb0242d678))
* Add Contributors Section and Contributing Guidelines ([#8](https://github.com/mckinsey/agents-at-scale-marketplace/issues/8)) ([5138db0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5138db06bbb90d4260302ca7abf9670b3854c981))
* Add Helm NOTES.txt templates for langfuse and phoenix ([#64](https://github.com/mckinsey/agents-at-scale-marketplace/issues/64)) ([5ad1299](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5ad129904763cbcd9bfafbf68da2d2724169424c))
* add httproute crd check ([#55](https://github.com/mckinsey/agents-at-scale-marketplace/issues/55)) ([88cbcf8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88cbcf8b643ee5a42220d5edead51645ad977402))
* Add MCP Inspector service ([#68](https://github.com/mckinsey/agents-at-scale-marketplace/issues/68)) ([932bbe6](https://github.com/mckinsey/agents-at-scale-marketplace/commit/932bbe655cbc3f124132a03d530a16bde458ab02))
* add Noah runtime administration agent service ([#69](https://github.com/mckinsey/agents-at-scale-marketplace/issues/69)) ([e21b306](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e21b306d2e98574c3156d9248c5eb9e888a23481))
* add workflow to validate PR titles against conventional commits ([#3](https://github.com/mckinsey/agents-at-scale-marketplace/issues/3)) ([591fdf5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/591fdf5794454ec2c587f6da870f993fdce7f29a))
* Ark Sandbox ([#83](https://github.com/mckinsey/agents-at-scale-marketplace/issues/83)) ([260097d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/260097dfe024ac8721e2d950c27e7bb3ae3e8f60))
* docs & phoenix migration & CI/CD ([#2](https://github.com/mckinsey/agents-at-scale-marketplace/issues/2)) ([aa62bdb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aa62bdb244cdccc51897587c6e5ff287223bd42b))
* Enhance ARK Platform Visibility ([#50](https://github.com/mckinsey/agents-at-scale-marketplace/issues/50)) ([78be24d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/78be24d51f085d03d12c6d050cdceaf9ad69b1e8))
* file-gateway support ([#88](https://github.com/mckinsey/agents-at-scale-marketplace/issues/88)) ([d085164](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d085164260843698ecdb0d54c86af8877217a1b9))
* langfuse docs and service migration ([#9](https://github.com/mckinsey/agents-at-scale-marketplace/issues/9)) ([8877603](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8877603701d45c8369b3df7c74c16897d8037cb0))
* migrate ark marketplace following anthropic plugin marketplace ([#77](https://github.com/mckinsey/agents-at-scale-marketplace/issues/77)) ([115d3aa](https://github.com/mckinsey/agents-at-scale-marketplace/commit/115d3aa73ae13621180950769b3eeebcc3d8f2cc))
* migrate contributor list from ark ([#67](https://github.com/mckinsey/agents-at-scale-marketplace/issues/67)) ([311aa95](https://github.com/mckinsey/agents-at-scale-marketplace/commit/311aa95d7b99ed13c4214c06348aa0533763118c))
* trigger first release for file-gateway ([#100](https://github.com/mckinsey/agents-at-scale-marketplace/issues/100)) ([bcf32b7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/bcf32b77d1d611e023472fa7077719ee3d073a8f))
* update CI/CD workflows and service configurations for Helm charts, add changelogs, and  documentation ([88b4714](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88b4714942e014fe8a16d50717bc6f1cc1a6afce))
* update docs with ark and trigger release ([#72](https://github.com/mckinsey/agents-at-scale-marketplace/issues/72)) ([0e55fb1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0e55fb12ae60c1b002adf830660b68f9b77c124c))
* use matrix strategy for charts ([#4](https://github.com/mckinsey/agents-at-scale-marketplace/issues/4)) ([cc399f7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc399f71244da01beb2f075114cc3452ac6c9592))


### Bug Fixes

* act condition to work in gh ([#10](https://github.com/mckinsey/agents-at-scale-marketplace/issues/10)) ([a9b5b29](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a9b5b29541571eb72706e0b0f1f57f05ba26603e))
* add explicit MCP server path for Ark 0.1.50 compatibility ([#90](https://github.com/mckinsey/agents-at-scale-marketplace/issues/90)) ([c13f7e2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c13f7e23123bfafe1f95254f3615b7b80fef2690))
* add file-gateway to CI workflow matrices ([#99](https://github.com/mckinsey/agents-at-scale-marketplace/issues/99)) ([fa36b98](https://github.com/mckinsey/agents-at-scale-marketplace/commit/fa36b98533ee76117f060258df623cb11df3849d))
* add file-gateway to CI workflows and README ([637ea73](https://github.com/mckinsey/agents-at-scale-marketplace/commit/637ea73aac0def0456bc3eab9c59907cda508af6))
* add file-gateway to marketplace.json ([#97](https://github.com/mckinsey/agents-at-scale-marketplace/issues/97)) ([89a7351](https://github.com/mckinsey/agents-at-scale-marketplace/commit/89a73510f5ffd77dbf0558e915976ef28ac739ba))
* add file-gateway to release-please config ([#92](https://github.com/mckinsey/agents-at-scale-marketplace/issues/92)) ([8ac4311](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8ac43119f2d937f6e28da19fadd7e0269a285639))
* added file gateway limitation to docs ([#95](https://github.com/mckinsey/agents-at-scale-marketplace/issues/95)) ([b53a7a2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b53a7a202241c2f4af752212b9dbcec8b4886602))
* docker builds architecture and trigger noah release ([#75](https://github.com/mckinsey/agents-at-scale-marketplace/issues/75)) ([9b85a55](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9b85a55bd32c8488d9995ac28457da0671300608))
* file api release ([#103](https://github.com/mckinsey/agents-at-scale-marketplace/issues/103)) ([e5cee4c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e5cee4cb1adde754b9ac904aca5a075fd81118b1))
* improve Helm repository update logic in CI/CD workflow ([#57](https://github.com/mckinsey/agents-at-scale-marketplace/issues/57)) ([2e50adf](https://github.com/mckinsey/agents-at-scale-marketplace/commit/2e50adf0bfdf1fdefe2c3b8206a90f9b534ce8e3))
* noah agent skip validation for ark install ([#82](https://github.com/mckinsey/agents-at-scale-marketplace/issues/82)) ([f4cfef7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f4cfef79077585148632c317c81408e5b5760ddb))
* noah context and tools ([#80](https://github.com/mckinsey/agents-at-scale-marketplace/issues/80)) ([f786ba9](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f786ba99f3e3ae8a68843c2ccd315af4130bf263))
* **phoenix:** add OTEL_EXPORTER_OTLP_PROTOCOL to secrets ([#89](https://github.com/mckinsey/agents-at-scale-marketplace/issues/89)) ([d568637](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d568637c67ab0962cd4a2cdd3cc607f8acedc554))
* scope noah RBAC to namespace and add argo CLI ([#86](https://github.com/mckinsey/agents-at-scale-marketplace/issues/86)) ([33a2cd8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/33a2cd84abca905f6d0f97c492600c5d3dee5049))
* set NEXT_PUBLIC_BASE_PATH environment variable for documentation… ([#47](https://github.com/mckinsey/agents-at-scale-marketplace/issues/47)) ([538e9bd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/538e9bd0f4eb5f45cebdea8b2ed4d1096ae799cd))
* update ARK platform link in documentation and adjust formatting … ([#45](https://github.com/mckinsey/agents-at-scale-marketplace/issues/45)) ([325bdf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/325bdf0d504cbcfeb3476b12ed8f48316f935707))
* update phoenix-helm version and digest in Chart.lock and Chart.yaml ([#52](https://github.com/mckinsey/agents-at-scale-marketplace/issues/52)) ([d42a08f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d42a08f45f8c310d0d3dacbb0708d9720ad01d79))

## [0.1.19](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.18...v0.1.19) (2026-01-14)


### Features

* trigger first release for file-gateway ([#100](https://github.com/mckinsey/agents-at-scale-marketplace/issues/100)) ([bcf32b7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/bcf32b77d1d611e023472fa7077719ee3d073a8f))

## [0.1.18](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.17...v0.1.18) (2026-01-14)


### Bug Fixes

* add file-gateway to CI workflow matrices ([#99](https://github.com/mckinsey/agents-at-scale-marketplace/issues/99)) ([fa36b98](https://github.com/mckinsey/agents-at-scale-marketplace/commit/fa36b98533ee76117f060258df623cb11df3849d))
* add file-gateway to marketplace.json ([#97](https://github.com/mckinsey/agents-at-scale-marketplace/issues/97)) ([89a7351](https://github.com/mckinsey/agents-at-scale-marketplace/commit/89a73510f5ffd77dbf0558e915976ef28ac739ba))

## [0.1.17](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.16...v0.1.17) (2026-01-13)


### Bug Fixes

* added file gateway limitation to docs ([#95](https://github.com/mckinsey/agents-at-scale-marketplace/issues/95)) ([b53a7a2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b53a7a202241c2f4af752212b9dbcec8b4886602))

## [0.1.16](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.15...v0.1.16) (2026-01-13)


### Features

* file-gateway support ([#88](https://github.com/mckinsey/agents-at-scale-marketplace/issues/88)) ([d085164](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d085164260843698ecdb0d54c86af8877217a1b9))


### Bug Fixes

* add explicit MCP server path for Ark 0.1.50 compatibility ([#90](https://github.com/mckinsey/agents-at-scale-marketplace/issues/90)) ([c13f7e2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c13f7e23123bfafe1f95254f3615b7b80fef2690))
* add file-gateway to release-please config ([#92](https://github.com/mckinsey/agents-at-scale-marketplace/issues/92)) ([8ac4311](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8ac43119f2d937f6e28da19fadd7e0269a285639))
* **phoenix:** add OTEL_EXPORTER_OTLP_PROTOCOL to secrets ([#89](https://github.com/mckinsey/agents-at-scale-marketplace/issues/89)) ([d568637](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d568637c67ab0962cd4a2cdd3cc607f8acedc554))

## [0.1.15](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.14...v0.1.15) (2025-12-12)


### Features

* Ark Sandbox ([#83](https://github.com/mckinsey/agents-at-scale-marketplace/issues/83)) ([260097d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/260097dfe024ac8721e2d950c27e7bb3ae3e8f60))


### Bug Fixes

* scope noah RBAC to namespace and add argo CLI ([#86](https://github.com/mckinsey/agents-at-scale-marketplace/issues/86)) ([33a2cd8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/33a2cd84abca905f6d0f97c492600c5d3dee5049))

## [0.1.14](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.13...v0.1.14) (2025-12-05)


### Bug Fixes

* noah context and tools ([#80](https://github.com/mckinsey/agents-at-scale-marketplace/issues/80)) ([f786ba9](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f786ba99f3e3ae8a68843c2ccd315af4130bf263))

## [0.1.13](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.12...v0.1.13) (2025-12-05)


### Features

* add a2a-inspector service ([#79](https://github.com/mckinsey/agents-at-scale-marketplace/issues/79)) ([6ef6b68](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6ef6b68e18a0e16236d1441f32d443a96d4d7d46))


### Bug Fixes

* noah agent skip validation for ark install ([#82](https://github.com/mckinsey/agents-at-scale-marketplace/issues/82)) ([f4cfef7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/f4cfef79077585148632c317c81408e5b5760ddb))

## [0.1.12](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.11...v0.1.12) (2025-12-03)


### Features

* Add MCP Inspector service ([#68](https://github.com/mckinsey/agents-at-scale-marketplace/issues/68)) ([932bbe6](https://github.com/mckinsey/agents-at-scale-marketplace/commit/932bbe655cbc3f124132a03d530a16bde458ab02))
* migrate ark marketplace following anthropic plugin marketplace ([#77](https://github.com/mckinsey/agents-at-scale-marketplace/issues/77)) ([115d3aa](https://github.com/mckinsey/agents-at-scale-marketplace/commit/115d3aa73ae13621180950769b3eeebcc3d8f2cc))

## [0.1.11](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.10...v0.1.11) (2025-12-03)


### Bug Fixes

* docker builds architecture and trigger noah release ([#75](https://github.com/mckinsey/agents-at-scale-marketplace/issues/75)) ([9b85a55](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9b85a55bd32c8488d9995ac28457da0671300608))

## [0.1.10](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.9...v0.1.10) (2025-12-02)


### Features

* update docs with ark and trigger release ([#72](https://github.com/mckinsey/agents-at-scale-marketplace/issues/72)) ([0e55fb1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0e55fb12ae60c1b002adf830660b68f9b77c124c))

## [0.1.9](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.8...v0.1.9) (2025-12-02)


### Features

* Add automated release management with Release Please and refactor CI/CD workflows ([#7](https://github.com/mckinsey/agents-at-scale-marketplace/issues/7)) ([a5edde7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a5edde7f937672bc1c45115f46bec049b8e50661))
* Add chart artifact attachment to GitHub Releases ([#49](https://github.com/mckinsey/agents-at-scale-marketplace/issues/49)) ([1c3195d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1c3195d8054ffb535afbb62736460dbb0242d678))
* Add Contributors Section and Contributing Guidelines ([#8](https://github.com/mckinsey/agents-at-scale-marketplace/issues/8)) ([5138db0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5138db06bbb90d4260302ca7abf9670b3854c981))
* Add Helm NOTES.txt templates for langfuse and phoenix ([#64](https://github.com/mckinsey/agents-at-scale-marketplace/issues/64)) ([5ad1299](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5ad129904763cbcd9bfafbf68da2d2724169424c))
* add httproute crd check ([#55](https://github.com/mckinsey/agents-at-scale-marketplace/issues/55)) ([88cbcf8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88cbcf8b643ee5a42220d5edead51645ad977402))
* add Noah runtime administration agent service ([#69](https://github.com/mckinsey/agents-at-scale-marketplace/issues/69)) ([e21b306](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e21b306d2e98574c3156d9248c5eb9e888a23481))
* add workflow to validate PR titles against conventional commits ([#3](https://github.com/mckinsey/agents-at-scale-marketplace/issues/3)) ([591fdf5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/591fdf5794454ec2c587f6da870f993fdce7f29a))
* docs & phoenix migration & CI/CD ([#2](https://github.com/mckinsey/agents-at-scale-marketplace/issues/2)) ([aa62bdb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aa62bdb244cdccc51897587c6e5ff287223bd42b))
* Enhance ARK Platform Visibility ([#50](https://github.com/mckinsey/agents-at-scale-marketplace/issues/50)) ([78be24d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/78be24d51f085d03d12c6d050cdceaf9ad69b1e8))
* langfuse docs and service migration ([#9](https://github.com/mckinsey/agents-at-scale-marketplace/issues/9)) ([8877603](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8877603701d45c8369b3df7c74c16897d8037cb0))
* migrate contributor list from ark ([#67](https://github.com/mckinsey/agents-at-scale-marketplace/issues/67)) ([311aa95](https://github.com/mckinsey/agents-at-scale-marketplace/commit/311aa95d7b99ed13c4214c06348aa0533763118c))
* update CI/CD workflows and service configurations for Helm charts, add changelogs, and  documentation ([88b4714](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88b4714942e014fe8a16d50717bc6f1cc1a6afce))
* use matrix strategy for charts ([#4](https://github.com/mckinsey/agents-at-scale-marketplace/issues/4)) ([cc399f7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc399f71244da01beb2f075114cc3452ac6c9592))


### Bug Fixes

* act condition to work in gh ([#10](https://github.com/mckinsey/agents-at-scale-marketplace/issues/10)) ([a9b5b29](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a9b5b29541571eb72706e0b0f1f57f05ba26603e))
* improve Helm repository update logic in CI/CD workflow ([#57](https://github.com/mckinsey/agents-at-scale-marketplace/issues/57)) ([2e50adf](https://github.com/mckinsey/agents-at-scale-marketplace/commit/2e50adf0bfdf1fdefe2c3b8206a90f9b534ce8e3))
* set NEXT_PUBLIC_BASE_PATH environment variable for documentation… ([#47](https://github.com/mckinsey/agents-at-scale-marketplace/issues/47)) ([538e9bd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/538e9bd0f4eb5f45cebdea8b2ed4d1096ae799cd))
* update ARK platform link in documentation and adjust formatting … ([#45](https://github.com/mckinsey/agents-at-scale-marketplace/issues/45)) ([325bdf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/325bdf0d504cbcfeb3476b12ed8f48316f935707))
* update phoenix-helm version and digest in Chart.lock and Chart.yaml ([#52](https://github.com/mckinsey/agents-at-scale-marketplace/issues/52)) ([d42a08f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d42a08f45f8c310d0d3dacbb0708d9720ad01d79))

## [0.1.8](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.7...v0.1.8) (2025-12-02)


### Features

* Add Helm NOTES.txt templates for langfuse and phoenix ([#64](https://github.com/mckinsey/agents-at-scale-marketplace/issues/64)) ([5ad1299](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5ad129904763cbcd9bfafbf68da2d2724169424c))
* add Noah runtime administration agent service ([#69](https://github.com/mckinsey/agents-at-scale-marketplace/issues/69)) ([e21b306](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e21b306d2e98574c3156d9248c5eb9e888a23481))
* migrate contributor list from ark ([#67](https://github.com/mckinsey/agents-at-scale-marketplace/issues/67)) ([311aa95](https://github.com/mckinsey/agents-at-scale-marketplace/commit/311aa95d7b99ed13c4214c06348aa0533763118c))

## [0.1.7](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.6...v0.1.7) (2025-11-13)


### Features

* Add automated release management with Release Please and refactor CI/CD workflows ([#7](https://github.com/mckinsey/agents-at-scale-marketplace/issues/7)) ([a5edde7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a5edde7f937672bc1c45115f46bec049b8e50661))
* Add chart artifact attachment to GitHub Releases ([#49](https://github.com/mckinsey/agents-at-scale-marketplace/issues/49)) ([1c3195d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1c3195d8054ffb535afbb62736460dbb0242d678))
* Add Contributors Section and Contributing Guidelines ([#8](https://github.com/mckinsey/agents-at-scale-marketplace/issues/8)) ([5138db0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5138db06bbb90d4260302ca7abf9670b3854c981))
* add httproute crd check ([#55](https://github.com/mckinsey/agents-at-scale-marketplace/issues/55)) ([88cbcf8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88cbcf8b643ee5a42220d5edead51645ad977402))
* add workflow to validate PR titles against conventional commits ([#3](https://github.com/mckinsey/agents-at-scale-marketplace/issues/3)) ([591fdf5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/591fdf5794454ec2c587f6da870f993fdce7f29a))
* docs & phoenix migration & CI/CD ([#2](https://github.com/mckinsey/agents-at-scale-marketplace/issues/2)) ([aa62bdb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aa62bdb244cdccc51897587c6e5ff287223bd42b))
* Enhance ARK Platform Visibility ([#50](https://github.com/mckinsey/agents-at-scale-marketplace/issues/50)) ([78be24d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/78be24d51f085d03d12c6d050cdceaf9ad69b1e8))
* langfuse docs and service migration ([#9](https://github.com/mckinsey/agents-at-scale-marketplace/issues/9)) ([8877603](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8877603701d45c8369b3df7c74c16897d8037cb0))
* update CI/CD workflows and service configurations for Helm charts, add changelogs, and  documentation ([88b4714](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88b4714942e014fe8a16d50717bc6f1cc1a6afce))
* use matrix strategy for charts ([#4](https://github.com/mckinsey/agents-at-scale-marketplace/issues/4)) ([cc399f7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc399f71244da01beb2f075114cc3452ac6c9592))


### Bug Fixes

* act condition to work in gh ([#10](https://github.com/mckinsey/agents-at-scale-marketplace/issues/10)) ([a9b5b29](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a9b5b29541571eb72706e0b0f1f57f05ba26603e))
* improve Helm repository update logic in CI/CD workflow ([#57](https://github.com/mckinsey/agents-at-scale-marketplace/issues/57)) ([2e50adf](https://github.com/mckinsey/agents-at-scale-marketplace/commit/2e50adf0bfdf1fdefe2c3b8206a90f9b534ce8e3))
* set NEXT_PUBLIC_BASE_PATH environment variable for documentation… ([#47](https://github.com/mckinsey/agents-at-scale-marketplace/issues/47)) ([538e9bd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/538e9bd0f4eb5f45cebdea8b2ed4d1096ae799cd))
* update ARK platform link in documentation and adjust formatting … ([#45](https://github.com/mckinsey/agents-at-scale-marketplace/issues/45)) ([325bdf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/325bdf0d504cbcfeb3476b12ed8f48316f935707))
* update phoenix-helm version and digest in Chart.lock and Chart.yaml ([#52](https://github.com/mckinsey/agents-at-scale-marketplace/issues/52)) ([d42a08f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d42a08f45f8c310d0d3dacbb0708d9720ad01d79))

## [0.1.6](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.5...v0.1.6) (2025-11-13)


### Features

* add httproute crd check ([#55](https://github.com/mckinsey/agents-at-scale-marketplace/issues/55)) ([88cbcf8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88cbcf8b643ee5a42220d5edead51645ad977402))

## [0.1.5](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.4...v0.1.5) (2025-11-12)


### Bug Fixes

* update phoenix-helm version and digest in Chart.lock and Chart.yaml ([#52](https://github.com/mckinsey/agents-at-scale-marketplace/issues/52)) ([d42a08f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d42a08f45f8c310d0d3dacbb0708d9720ad01d79))

## [0.1.4](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.3...v0.1.4) (2025-11-11)


### Features

* Enhance ARK Platform Visibility ([#50](https://github.com/mckinsey/agents-at-scale-marketplace/issues/50)) ([78be24d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/78be24d51f085d03d12c6d050cdceaf9ad69b1e8))

## [0.1.3](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.2...v0.1.3) (2025-11-10)


### Bug Fixes

* set NEXT_PUBLIC_BASE_PATH environment variable for documentation… ([#47](https://github.com/mckinsey/agents-at-scale-marketplace/issues/47)) ([538e9bd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/538e9bd0f4eb5f45cebdea8b2ed4d1096ae799cd))

## [0.1.2](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.1...v0.1.2) (2025-11-10)


### Bug Fixes

* update ARK platform link in documentation and adjust formatting … ([#45](https://github.com/mckinsey/agents-at-scale-marketplace/issues/45)) ([325bdf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/325bdf0d504cbcfeb3476b12ed8f48316f935707))

## [0.1.1](https://github.com/mckinsey/agents-at-scale-marketplace/compare/v0.1.0...v0.1.1) (2025-11-10)


### Features

* Add automated release management with Release Please and refactor CI/CD workflows ([#7](https://github.com/mckinsey/agents-at-scale-marketplace/issues/7)) ([a5edde7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a5edde7f937672bc1c45115f46bec049b8e50661))
* Add Contributors Section and Contributing Guidelines ([#8](https://github.com/mckinsey/agents-at-scale-marketplace/issues/8)) ([5138db0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5138db06bbb90d4260302ca7abf9670b3854c981))
* add workflow to validate PR titles against conventional commits ([#3](https://github.com/mckinsey/agents-at-scale-marketplace/issues/3)) ([591fdf5](https://github.com/mckinsey/agents-at-scale-marketplace/commit/591fdf5794454ec2c587f6da870f993fdce7f29a))
* docs & phoenix migration & CI/CD ([#2](https://github.com/mckinsey/agents-at-scale-marketplace/issues/2)) ([aa62bdb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aa62bdb244cdccc51897587c6e5ff287223bd42b))
* langfuse docs and service migration ([#9](https://github.com/mckinsey/agents-at-scale-marketplace/issues/9)) ([8877603](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8877603701d45c8369b3df7c74c16897d8037cb0))
* update CI/CD workflows and service configurations for Helm charts, add changelogs, and  documentation ([88b4714](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88b4714942e014fe8a16d50717bc6f1cc1a6afce))
* use matrix strategy for charts ([#4](https://github.com/mckinsey/agents-at-scale-marketplace/issues/4)) ([cc399f7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc399f71244da01beb2f075114cc3452ac6c9592))


### Bug Fixes

* act condition to work in gh ([#10](https://github.com/mckinsey/agents-at-scale-marketplace/issues/10)) ([a9b5b29](https://github.com/mckinsey/agents-at-scale-marketplace/commit/a9b5b29541571eb72706e0b0f1f57f05ba26603e))

## Changelog
