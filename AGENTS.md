# kora_qa agent guide

In-game Gherkin runner for the QA panel.

- Scenarios and aliases live in `.workspace/qa/` (`*.feature`, `qa.lua`). `server/registry.lua` reads `<resource>/.workspace/qa/qa.lua` first and falls back to `tests/qa.lua`.
- Smoke tests: `.workspace/test/run.sh` (needs kora_lib's `.workspace/test/` as a sibling checkout).
- Step library: `shared/steps.json`; keep it in step with `server/steps.lua`.
