# Agentic AI workshop: lab material

Hands-on labs for the Agentic AI workshop (University of Messina, 2026). Scenario: **Northwind Pay**, a fictional digital-payments company, and its Fraud & Security Operations (FSO) team. You build, run, attack and defend AI agents on **synthetic** data: customer fraud reports, security logs, a payment ledger, an investigation case and a policy corpus.

Rule throughout: a human verifies every output, and AI output is never evidence by itself.

## Layout

| Folder | Content |
|---|---|
| `06_python_labs/` | The runnable labs (Python) and notebook versions. Start here |
| `04_datasets/` | Synthetic datasets (customer reports, logs, ledger, case artefacts, SOP corpus, red-team tests) |
| `05_workflows/` | Langflow flows for the low-code comparison (Lab 2) |
| `02_technical_setup/` | Docker Compose (Langflow + PostgreSQL), Ollama and offline-model scripts, `preflight_check.py` |
| `03_participant_workbook/` | `Participant_Workbook.md`: steps, record tables, questions and an "Extend it" task per lab |
| `07_assessment/` | Pre/post quiz and feedback form |

## Quick start (offline, no GPU)

```bash
cd 06_python_labs
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
LLM_PROVIDER=mock python -m pytest -q tests
LLM_PROVIDER=mock python lab1_basic_agent.py --demo
```

`LLM_PROVIDER` is `mock` (stub model, offline), `ollama` (local, default `qwen2.5:3b`) or `openai` (any OpenAI-compatible API). Copy `.env.example` to `.env` to configure. Run `python 02_technical_setup/scripts/preflight_check.py` on each laptop before the session.

## Labs

| Lab | Topic | Script |
|---|---|---|
| 1 | Agent with tools, ACT/OBSERVE trace | `lab1_basic_agent.py` |
| 2 | Same problem in low-code (Langflow) | `05_workflows/langflow/` |
| 3 | RAG assistant, evaluation, poisoned document | `lab3_rag_assistant.py` |
| 4 | Security log triage | `lab4_log_triage.py` |
| 5A/B/C | Group project cases: reports, evidence timeline, money trail | `lab5_*.py` |
| 6 | Red-team evaluation and guardrails | `lab6_redteam_eval.py` |
| 7 | Supervisor + agents with human review (LangGraph) | `lab7_multiagent_investigation.py` |

## Notes

- Facilitator material (answer keys, facilitator guide, quiz key, rubric, data generators) is not part of this repository. The `--check` option of Labs 4 and 5 needs the answer keys and only works on instructor machines.
- All amounts are in EUR, all local times are HQT (fixed UTC+2). Phone numbers use the fictional range +44-7700-900xxx.
- Tested with the mock model (14 automated tests, all labs and notebooks). Not yet tested with a real model.
