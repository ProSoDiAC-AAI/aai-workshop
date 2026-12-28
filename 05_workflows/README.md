# 05_workflows - Langflow flows (low-code labs)

Langflow is the low-code tool for this course (Northwind Pay FSO training scenario). Flowise was archived by its maintainers (end of life 31 Aug 2026),
so no Flowise flows are included.

| File | Lab | What it does |
|---|---|---|
| `langflow/Lab2_Report_Processing.langflow.json` | Lab 2 | Chat Input > triage Prompt (SOP-01 priority rules, JSON output, injection warning) > Language Model (Ollama qwen2.5:7b) > Chat Output |
| `langflow/Lab3_FSO_Knowledge_Assistant_RAG.langflow.json` | Lab 3 Part B | Chat Input > Knowledge (retrieve from KB `northwind_sops`) > Parser > answer-only-from-SOPs Prompt > Agent (Ollama qwen2.5:7b) > Chat Output |

Import: Langflow > Projects > Import (upload), or `02_technical_setup/scripts/langflow_import_and_test.py`.
Both flows were adapted from flows exported from Langflow 1.14.0 (the prompts were rewritten for this scenario); import them and run one test before the session. In Docker, set the Ollama base URL to `http://host.docker.internal:11434`.
The Lab 3 flow needs the Knowledge Base `northwind_sops` (script option `--create-kb`, or the Knowledge page with Ollama `nomic-embed-text`).
