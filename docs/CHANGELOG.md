# Changelog

## [1.0.2](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v1.0.1...marketplace-docs-v1.0.2) (2026-12-11)


### Bug Fixes

* remediate next Nov-2026 CVEs (XRAY-1201556) — bump to 15.5.29 + tolerate ([#523](https://github.com/mckinsey/agents-at-scale-marketplace/issues/523)) ([5d7ad8c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5d7ad8c574f6707134366f62496def38ba5da9b4))

## [1.0.1](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v1.0.0...marketplace-docs-v1.0.1) (2026-12-10)


### Bug Fixes

* **deps:** close the Xray advisory batch blocking every PR gate ([#485](https://github.com/mckinsey/agents-at-scale-marketplace/issues/485)) ([1a2c073](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1a2c0732273664f5d519c7ea3e80c6b66a0424be))
* note to say ark-sandbox is not maintained ([#515](https://github.com/mckinsey/agents-at-scale-marketplace/issues/515)) ([9bd27b2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9bd27b2c09131cdba9b5cfabe94a6f095f547953))
* remediate Brotli and newly-flagged Xray dependency CVEs ([#522](https://github.com/mckinsey/agents-at-scale-marketplace/issues/522)) ([0eac711](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0eac711624a3887a6228bb14359791e045345993))

## [1.0.0](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.20...marketplace-docs-v1.0.0) (2026-09-08)


### ⚠ BREAKING CHANGES

* **scheduler:** maxActiveSandboxes now defaults to 25 instead of 0 (unlimited). Set scheduler.config.maxActiveSandboxes to 0 to restore the previous behaviour.

### Features

* **kubernetes-mcp-server:** hold MCP address in an Ark Configuration ([#423](https://github.com/mckinsey/agents-at-scale-marketplace/issues/423)) ([46332d1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/46332d175a43061ced919f5a433bc1da2916f992))


### Bug Fixes

* **deps:** pin uuid under form-data2 ([#411](https://github.com/mckinsey/agents-at-scale-marketplace/issues/411)) ([5f6a093](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5f6a0939d9aa6f562333b431a23eebc95b273a6b))
* **docs:** bump sharp to 0.35.4 for libheif CVEs ([#418](https://github.com/mckinsey/agents-at-scale-marketplace/issues/418)) ([1026ac4](https://github.com/mckinsey/agents-at-scale-marketplace/commit/1026ac44ce4e502dd2493097a0719d5eff24aa23))
* **scheduler:** bound concurrent sandbox creation and default the cap to 25 ([#437](https://github.com/mckinsey/agents-at-scale-marketplace/issues/437)) ([0afdaf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/0afdaf0b1d41bc6aed3bc020b4c4f6cd883b5fb6))

## [0.1.20](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.19...marketplace-docs-v0.1.20) (2026-08-21)


### Features

* add JFrog Xray dependency and containers scans to CI ([#366](https://github.com/mckinsey/agents-at-scale-marketplace/issues/366)) ([6baaeb6](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6baaeb6023a2e2e24802750ecafe3f3bc216a4c4))
* Add support for mcp tools to openai-responses-executor and update to Companies House mcp ([#342](https://github.com/mckinsey/agents-at-scale-marketplace/issues/342)) ([9bee5e7](https://github.com/mckinsey/agents-at-scale-marketplace/commit/9bee5e7d2cecc4f6284a6bd0c9a543ce6260589b))

## [0.1.19](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.18...marketplace-docs-v0.1.19) (2026-08-05)


### Bug Fixes

* USe correct image for file-gateway MCP ([#381](https://github.com/mckinsey/agents-at-scale-marketplace/issues/381)) ([4de80a0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/4de80a0e3b1aa7e2b18b9d32a8dc48b7e817a0cd))

## [0.1.18](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.17...marketplace-docs-v0.1.18) (2026-08-05)


### Bug Fixes

* Update versitygw config to use s3 backend ([#356](https://github.com/mckinsey/agents-at-scale-marketplace/issues/356)) ([cc724ce](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cc724ce5d772e627956fbe8c11661b40fab60073))

## [0.1.17](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.16...marketplace-docs-v0.1.17) (2026-07-28)


### Features

* add argo-make-author agent to marketplace ([#328](https://github.com/mckinsey/agents-at-scale-marketplace/issues/328)) ([21d1f5c](https://github.com/mckinsey/agents-at-scale-marketplace/commit/21d1f5c3d855084a89f0d75af42f25f62c50b9b8))
* publish read-only kubernetes-mcp-server as a marketplace mcp ([#327](https://github.com/mckinsey/agents-at-scale-marketplace/issues/327)) ([aebc41f](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aebc41f64106cc2b5a9300a378de363c710c2f79))

## [0.1.16](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.15...marketplace-docs-v0.1.16) (2026-06-15)


### Features

* file inputs for the OpenAI Responses executor ([#258](https://github.com/mckinsey/agents-at-scale-marketplace/issues/258)) ([fa66686](https://github.com/mckinsey/agents-at-scale-marketplace/commit/fa66686b12e0c5edf011d7231799216e75a3b71d))

## [0.1.15](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.14...marketplace-docs-v0.1.15) (2026-04-16)


### Features

* **executors/claude-agent-sdk:** add scheduler for sandbox-based session isolation ([#192](https://github.com/mckinsey/agents-at-scale-marketplace/issues/192)) ([33f8521](https://github.com/mckinsey/agents-at-scale-marketplace/commit/33f85217d12c2e8bdeea0c77c880c10a91ecf45e))

## [0.1.14](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.13...marketplace-docs-v0.1.14) (2026-04-14)


### Features

* marketplace install detection and url discovery ([#196](https://github.com/mckinsey/agents-at-scale-marketplace/issues/196)) ([b016ccf](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b016ccf3203d5895ff7e70b40d349a66bf512bdf))
* OpenAI responses executor ([#179](https://github.com/mckinsey/agents-at-scale-marketplace/issues/179)) ([cb852e1](https://github.com/mckinsey/agents-at-scale-marketplace/commit/cb852e11420a5228993e76e4e0c95e45b0a24e5a))
* **openai-responses:** improve example agents and docs ([#211](https://github.com/mckinsey/agents-at-scale-marketplace/issues/211)) ([8826200](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88262007dbe3e231a613c5e8de96af25d535c065))

## [0.1.13](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.12...marketplace-docs-v0.1.13) (2026-03-30)


### Features

* **executor-claude-agent-sdk:** read model config from Model CRD ([#158](https://github.com/mckinsey/agents-at-scale-marketplace/issues/158)) ([df75acb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/df75acb09ef1b57226b38fc857db0c0d566ca697))

## [0.1.12](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.11...marketplace-docs-v0.1.12) (2026-03-25)


### Features

* **executor-claude-agent-sdk:** add MCP server support ([#150](https://github.com/mckinsey/agents-at-scale-marketplace/issues/150)) ([39caf9e](https://github.com/mckinsey/agents-at-scale-marketplace/commit/39caf9e9aa25b67022d53e8d857b23955ff7a603))
* **executor-claude-agent-sdk:** add native Claude Agent SDK executor ([#146](https://github.com/mckinsey/agents-at-scale-marketplace/issues/146)) ([af4ac81](https://github.com/mckinsey/agents-at-scale-marketplace/commit/af4ac81fb6d78eda5dfafd2461c18c41ac580a8d))
* **executor-langchain:** conversation history management ([#138](https://github.com/mckinsey/agents-at-scale-marketplace/issues/138)) ([b7b4241](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b7b42417cdeb8fc988dace57952b2c5f49a30c21))

## [0.1.11](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.10...marketplace-docs-v0.1.11) (2026-02-26)


### Features

* langchain executor service ([#124](https://github.com/mckinsey/agents-at-scale-marketplace/issues/124)) ([8594e7d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8594e7d1b52e8dd83689eb6d8d445e0cea8b6a32))

## [0.1.10](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.9...marketplace-docs-v0.1.10) (2026-01-13)


### Bug Fixes

* added file gateway limitation to docs ([#95](https://github.com/mckinsey/agents-at-scale-marketplace/issues/95)) ([b53a7a2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/b53a7a202241c2f4af752212b9dbcec8b4886602))

## [0.1.9](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.8...marketplace-docs-v0.1.9) (2026-01-13)


### Features

* file-gateway support ([#88](https://github.com/mckinsey/agents-at-scale-marketplace/issues/88)) ([d085164](https://github.com/mckinsey/agents-at-scale-marketplace/commit/d085164260843698ecdb0d54c86af8877217a1b9))


### Bug Fixes

* add explicit MCP server path for Ark 0.1.50 compatibility ([#90](https://github.com/mckinsey/agents-at-scale-marketplace/issues/90)) ([c13f7e2](https://github.com/mckinsey/agents-at-scale-marketplace/commit/c13f7e23123bfafe1f95254f3615b7b80fef2690))

## [0.1.8](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.7...marketplace-docs-v0.1.8) (2025-12-12)


### Features

* Ark Sandbox ([#83](https://github.com/mckinsey/agents-at-scale-marketplace/issues/83)) ([260097d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/260097dfe024ac8721e2d950c27e7bb3ae3e8f60))


### Bug Fixes

* scope noah RBAC to namespace and add argo CLI ([#86](https://github.com/mckinsey/agents-at-scale-marketplace/issues/86)) ([33a2cd8](https://github.com/mckinsey/agents-at-scale-marketplace/commit/33a2cd84abca905f6d0f97c492600c5d3dee5049))

## [0.1.7](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.6...marketplace-docs-v0.1.7) (2025-12-05)


### Features

* add a2a-inspector service ([#79](https://github.com/mckinsey/agents-at-scale-marketplace/issues/79)) ([6ef6b68](https://github.com/mckinsey/agents-at-scale-marketplace/commit/6ef6b68e18a0e16236d1441f32d443a96d4d7d46))

## [0.1.6](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.5...marketplace-docs-v0.1.6) (2025-12-03)


### Features

* Add MCP Inspector service ([#68](https://github.com/mckinsey/agents-at-scale-marketplace/issues/68)) ([932bbe6](https://github.com/mckinsey/agents-at-scale-marketplace/commit/932bbe655cbc3f124132a03d530a16bde458ab02))
* migrate ark marketplace following anthropic plugin marketplace ([#77](https://github.com/mckinsey/agents-at-scale-marketplace/issues/77)) ([115d3aa](https://github.com/mckinsey/agents-at-scale-marketplace/commit/115d3aa73ae13621180950769b3eeebcc3d8f2cc))

## [0.1.5](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.4...marketplace-docs-v0.1.5) (2025-12-02)


### Features

* add Noah runtime administration agent service ([#69](https://github.com/mckinsey/agents-at-scale-marketplace/issues/69)) ([e21b306](https://github.com/mckinsey/agents-at-scale-marketplace/commit/e21b306d2e98574c3156d9248c5eb9e888a23481))
* migrate contributor list from ark ([#67](https://github.com/mckinsey/agents-at-scale-marketplace/issues/67)) ([311aa95](https://github.com/mckinsey/agents-at-scale-marketplace/commit/311aa95d7b99ed13c4214c06348aa0533763118c))

## [0.1.4](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.3...marketplace-docs-v0.1.4) (2025-11-11)


### Features

* Enhance ARK Platform Visibility ([#50](https://github.com/mckinsey/agents-at-scale-marketplace/issues/50)) ([78be24d](https://github.com/mckinsey/agents-at-scale-marketplace/commit/78be24d51f085d03d12c6d050cdceaf9ad69b1e8))

## [0.1.3](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.2...marketplace-docs-v0.1.3) (2025-11-10)


### Bug Fixes

* set NEXT_PUBLIC_BASE_PATH environment variable for documentation… ([#47](https://github.com/mckinsey/agents-at-scale-marketplace/issues/47)) ([538e9bd](https://github.com/mckinsey/agents-at-scale-marketplace/commit/538e9bd0f4eb5f45cebdea8b2ed4d1096ae799cd))

## [0.1.2](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.1...marketplace-docs-v0.1.2) (2025-11-10)


### Bug Fixes

* update ARK platform link in documentation and adjust formatting … ([#45](https://github.com/mckinsey/agents-at-scale-marketplace/issues/45)) ([325bdf0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/325bdf0d504cbcfeb3476b12ed8f48316f935707))

## [0.1.1](https://github.com/mckinsey/agents-at-scale-marketplace/compare/marketplace-docs-v0.1.0...marketplace-docs-v0.1.1) (2025-11-10)


### Features

* Add Contributors Section and Contributing Guidelines ([#8](https://github.com/mckinsey/agents-at-scale-marketplace/issues/8)) ([5138db0](https://github.com/mckinsey/agents-at-scale-marketplace/commit/5138db06bbb90d4260302ca7abf9670b3854c981))
* docs & phoenix migration & CI/CD ([#2](https://github.com/mckinsey/agents-at-scale-marketplace/issues/2)) ([aa62bdb](https://github.com/mckinsey/agents-at-scale-marketplace/commit/aa62bdb244cdccc51897587c6e5ff287223bd42b))
* langfuse docs and service migration ([#9](https://github.com/mckinsey/agents-at-scale-marketplace/issues/9)) ([8877603](https://github.com/mckinsey/agents-at-scale-marketplace/commit/8877603701d45c8369b3df7c74c16897d8037cb0))
* update CI/CD workflows and service configurations for Helm charts, add changelogs, and  documentation ([88b4714](https://github.com/mckinsey/agents-at-scale-marketplace/commit/88b4714942e014fe8a16d50717bc6f1cc1a6afce))

## Changelog
