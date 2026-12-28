# Agentic AI workshop: lab material

Hands-on labs for the Agentic AI workshop. Scenario: **Northwind Pay**, a fictional digital-payments company, and its Fraud & Security Operations (FSO) team. You build, run, attack and defend AI agents on **synthetic** data: customer fraud reports, security logs, a payment ledger, an investigation case and a policy corpus.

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

`LLM_PROVIDER` is `mock` (stub model, offline), `ollama` (local, default `qwen2.5:7b`) or `openai` (any OpenAI-compatible API). Copy `.env.example` to `.env` to configure. Run `python 02_technical_setup/scripts/preflight_check.py` on each laptop before the session.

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

## Setup on macOS

The Python labs run on macOS as they are (Python 3.10 or newer). This section was written from the scripts and has not been tested on a Mac yet: run the checks at the end before the session.

1. **Python and the lab environment.** Check `python3 --version`; if it is older than 3.10, install a newer one with `brew install python@3.12`. Then:
   ```bash
   bash 02_technical_setup/scripts/setup_python_env.sh
   source 06_python_labs/.venv/bin/activate
   ```
   The script creates `06_python_labs/.venv`, installs the requirements, copies `.env.example` to `.env` and runs the tests in mock mode. Keep the environment activated: `run_all_labs.sh` calls `python`, which on macOS exists only inside the venv.
2. **A local model (optional, for runs with a real model).** `install_ollama_linux.sh` is for Linux only. On macOS:
   ```bash
   brew install ollama        # or download the Ollama app from ollama.com
   ollama serve &             # not needed if you use the app
   ollama pull qwen2.5:7b
   ollama pull nomic-embed-text
   ```
   Then in `06_python_labs/.env` set `LLM_PROVIDER=ollama` (and `EMBED_PROVIDER=ollama` to use embeddings instead of keyword search). On Apple Silicon the 7B model runs on the built-in GPU (16 GB of memory recommended).
3. **Langflow for Lab 2 (optional).** Install Docker Desktop, then:
   ```bash
   cp 02_technical_setup/compose.env.example 02_technical_setup/.env   # edit the passwords
   docker compose -f 02_technical_setup/docker-compose.yml --env-file 02_technical_setup/.env up -d
   ```
   Langflow reaches Ollama on the Mac through `host.docker.internal`, which Docker Desktop provides. Import the two flows from `05_workflows/langflow/` in the Langflow interface (see `05_workflows/README.md`).
   Default model: `qwen2.5:7b` (about 4.7 GB; 16 GB of RAM recommended). **To switch to the smaller 3B model** (8 GB machines): run `ollama pull qwen2.5:3b`, then `export LLM_MODEL=qwen2.5:3b` before the labs (or set `LLM_MODEL=qwen2.5:3b` in `06_python_labs/.env`); in Langflow open the Agent / LLM node and pick `qwen2.5:3b` in the model list. Switch back by removing the variable. Expect the Lab 3 flow to be unreliable with the 3B model: it may refuse although the answer is in the retrieved extracts, or contradict itself. This is a model-size limit, not a setup error.
4. **Notebooks (optional).** `jupyter lab` from inside the activated environment, then open the files in `06_python_labs/notebooks/`.
5. **Check before the session.**
   ```bash
   python 02_technical_setup/scripts/preflight_check.py
   cd 06_python_labs && LLM_PROVIDER=mock python -m pytest -q tests
   ```
   Both should pass in mock mode. With Ollama running, also try `LLM_PROVIDER=ollama python lab1_basic_agent.py --demo`.

Offline kits (the GGUF model and wheel download scripts) were written for Linux and are not covered here.

## Notes

- Facilitator material (answer keys, facilitator guide, quiz key, rubric, data generators) is not part of this repository. The `--check` option of Labs 4 and 5 needs the answer keys and only works on instructor machines.
- All amounts are in EUR, all local times are HQT (fixed UTC+2). Phone numbers use the fictional range +44-7700-900xxx.
- Tested with the mock model (14 automated tests, all labs and notebooks). Not yet tested with a real model.
