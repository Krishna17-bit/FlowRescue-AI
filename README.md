# FlowRescue AI

Static analysis and reviewable repairs for n8n workflow JSON.

## Business problem

Workflow authors need to identify invalid graph references and operational risks before importing changes into an n8n workspace.

## Intended users

Workflow engineers, automation agencies and technical reviewers.

## Implemented capabilities

Graph validation, deterministic risk rules, a topology dashboard, bounded repair suggestions, before-and-after static verification and JSON reports.

## System architecture

```mermaid
flowchart LR
    JSON[Workflow JSON] --> API[FastAPI]
    API --> Core[Parser and graph checks]
    Core --> Findings[Findings]
    Findings --> Patch[Repair proposal]
    Patch --> Compare[Static verification and JSON report]
```

## Technology stack

Python, FastAPI, native browser UI, Docker and pytest.

## Repository structure

The repository root is canonical. `flowrescue/`, `examples/` and `tests/` under the root are maintained entry points. The nested `FlowRescue-AI/` tree remains available for existing consumers.

## Quick start

From a fresh clone, activate a Python virtual environment before installing dependencies. The terminal examples below use separate shell commands from the same start directory unless the snippet changes directory.

```bash
python -m pip install -r requirements-dev.txt
uvicorn flowrescue.web:app --host 127.0.0.1 --port 8080
```

## Reproducible demonstration

Run from the project directory containing the installed source. For the repositories with a nested app, follow the working directory shown in the command.

```bash
# Open http://127.0.0.1:8080 and choose Load broken demo,
# or examine the terminal output:
python - <<'RUN'
import json
from pathlib import Path
from flowrescue.core import analyze, repair, verify_changes
workflow = json.loads(Path("examples/broken-workflow.json").read_text())
patched, changes = repair(workflow)
print(sorted({finding["code"] for finding in analyze(workflow)["findings"]}))
print(verify_changes(workflow, patched)["resolved_codes"])
RUN
```

### Example input and output

The [fixture](examples/broken-workflow.json) triggers findings including HTTP_TIMEOUT and RETRY_IDEMPOTENCY. The proposed timeout resolves HTTP_TIMEOUT. The mutation retry remains a manual review item.

## Testing

Install pytest if your project requirements did not already install it.

```bash
python -m pytest -q
```

## Security and privacy

Use sanitised workflow exports, keep analysis local, and review any proposal before importing it into n8n. The HTTP application is intended for a trusted workstation.

## Deployment boundaries

`docker compose up --build` from the root uses a loopback port mapping and a read-only container filesystem. Open port 8080 locally.

## Known limitations

Rules evaluate static JSON. Scenario flags describe inferred risk. Connector behaviour, runtime timing and service outages require separate validation.

## Roadmap

Expand versioned fixtures and review the nested compatibility layout with downstream users.

## License

[MIT](LICENSE).
