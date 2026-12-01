# kora_qa (archived)

This repository is archived and no longer maintained.

kora_qa was the in-game runner for Gherkin test scenarios served by kora-qa-panel. The QA panel is retired, so this resource is too.

Kora resources no longer ship QA scenario files or `qa_feature` manifest entries. kora_lib keeps the
`Kora.qa` API (`Kora.qa.mark` and friends) as a no-op unless a QA run is active, so existing
calls in resources keep working. The `kora_lib_audit_client` / `kora_lib_audit_server` console
commands are part of kora_lib and do not need this repository.

The code and full history remain here for reference.
