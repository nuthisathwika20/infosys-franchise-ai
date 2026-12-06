# infosys-franchise-ai
# Agentic AI for Franchise Management System with Performance Monitoring Assistance
# FranchiseOps AI
**Infosys Springboard Internship 7.0 · Batch 4**

Project: FranchiseOps AI — an intelligent, multi-agent franchise operations platform.

## Contents
1. Project Overview
2. Problem and Proposed Solution
3. Main Features
4. AI Agents and Orchestration
5. AI Copilot: SQL, Agents, RAG and Taught Answers
6. Digital Twin and Simulators
7. Architecture
8. Technology Stack
9. Repository Structure
10. Run in Google Colab
11. Run with Docker
12. Hardware Profiles: FULL, LITE and OFF
13. Roles and Demo Accounts
14. Knowledge Base and Copilot Teaching Data
15. Model Performance and Copilot Evaluation
16. Screenshot Evidence
17. Python Dependencies
18. What Was Built
19. Team and Mentor
20. Problems Faced and Resolutions
21. Limitations and Future Work
22. Licence

---

## 1. Project Overview

FranchiseOps AI is a decision-support and operations-management application for a franchise network. It brings together operational data, specialist AI agents, a policy-aware action workflow, an AI Copilot, a knowledge base and what-if simulators in one web dashboard.

The platform is designed to help franchise stakeholders identify outlet-level issues earlier, understand the evidence behind operational risks, decide what should happen next and retain an auditable record of actions and approvals.

**Project Status:** The current deliverable is a working demonstration using seeded and simulated operational data, with data-feed endpoints and import facilities for external records. Unless a real point-of-sale, HR, inventory or other business integration has been configured, dashboard metrics should be described as demonstration data—not as verified live figures from an external franchise business.

## 2. Problem and Proposed Solution

### Problem

Franchise operations commonly spread information across separate sales, inventory, workforce, marketing, customer-feedback and compliance systems. This can make it difficult for a central operations team to:

- Spot emerging risks across multiple outlets.
- Distinguish isolated incidents from recurring operational problems.
- Connect stock, staffing, sales, audit and customer-feedback signals.
- Decide which proposed actions can be automated and which require approval.
- Find the policy or procedure that supports a decision.
- Preserve accountability for approvals, changes and follow-up work.

### Solution

FranchiseOps AI combines operational monitoring and decision support in a single application:

- Collect and organise data from the application database, seeded demonstration data, CSV/JSON imports and configured data feeds.
- Analyse the operation with eight specialist agents and a coordinating Intelligence Engine.
- Prioritise findings using outlet health scoring, risk levels and action recommendations.
- Govern actions through role-based access, approval chains, policy controls and audit history.
- Answer questions through a Copilot that can use read-only SQL, agent findings, retrieved knowledge and administrator-taught answers.
- Explore scenarios using six what-if simulators in the Digital Twin without changing the live operational database.

## 3. Main Features

| Area | What it provides |
|---|---|
| Command Center / Home | Network-level KPIs, outlet health, open actions, alerts, trends and a live operational map. |
| Outlet Management | Outlet profiles, performance tiers, health drill-downs and outlet-level trends. |
| Inventory Operations | Stock cover, demand signals, stockout risk, reorder recommendations and purchase-order workflow. |
| Workforce Operations | Attendance, overtime, staffing risk and modelled attrition probability. |
| Marketing | Campaign performance, customer segments, conversion and ROI analysis. |
| Audit and Compliance | Inspection records, audit scores, findings and corrective-action workflow. |
| Sentiment and Feedback | Customer ratings, complaint themes, sentiment signals and service-recovery actions. |
| Live Map | Geographic view of outlets, health status and open operational tickets. |
| Data Feed Center | Validated ingestion endpoints and import paths for supported business records. |
| Approvals and Actions | Proposed actions, approval queues, policy gates, ownership, escalation and audit trail. |
| AI Copilot | Natural-language access to operational SQL answers, agent analysis, knowledge retrieval and taught Q&A. |
| Knowledge Base | Built-in sample SOP documents plus uploaded/imported knowledge passages. |
| Digital Twin | Six what-if simulators for inventory, workforce, outlet P&L, marketing, sentiment and audit. |
| Admin | Runtime/GPU diagnostics, user management, role access, Copilot teaching, Copilot insights, system checks and data governance. |
| Reports and Notifications | On-demand reports and notification workflows; email or third-party channels require their integrations and credentials to be configured. |

The application also includes user registration, profile management, account locking, outlet-scoped access and a backend-enforced safeguard that prevents the final remaining Admin account from being demoted or deleted.

## 4. AI Agents and Orchestration

The Franchise domain registers eight specialist agents. The planner selects agents based on the question or scheduled cycle. Findings are aggregated by the Intelligence Engine; re-planning rules can invoke additional agents when the initial findings indicate elevated risk.

| Agent | Responsibility | Main Method / Evidence |
|---|---|---|
| Outlet | Evaluates outlet performance and groups outlets into performance tiers. | K-Means-based outlet segmentation and operational metrics. Contributes 30% of the configured health score. |
| Inventory | Identifies low stock cover, demand risk and replenishment needs. | Demand/coverage calculations, lead-time checks and reorder rules. Contributes 20% of the health score. |
| Staff / Workforce | Analyses workforce attendance, overtime and employee attrition risk. | Logistic Regression attrition model plus attendance and staffing rules. Contributes 20% of the health score. |
| Marketing | Reviews campaign performance and customer segments; suggests campaign or budget actions. | Campaign ROI calculations and K-Means customer segmentation. Contributes 15% of the health score. |
| Audit | Evaluates inspection results and flags compliance failures requiring remediation. | Threshold-based audit classification and corrective-action rules. Contributes 15% of the health score. |
| Feedback | Detects sentiment and recurring customer complaint themes. | VADER sentiment scoring and issue-category analysis. |
| Anomaly | Flags unusual operational patterns for review. | Isolation Forest and explicit threshold checks over available operational signals. |
| Digest | Consolidates operational findings into a management/weekly digest. | Agent-result aggregation and summary generation. |

### Orchestration and Health Score

The planner starts the relevant agents and can re-plan based on risk. For example, inventory risk can trigger Marketing analysis; a high audit risk can add Staff and Feedback analysis; and an outlet risk can add Inventory and Staff analysis.

The configured outlet health score is:

```text
Health Score = 0.30 × Outlet
            + 0.20 × Inventory
            + 0.20 × Staff
            + 0.15 × Marketing
            + 0.15 × Audit
```

Feedback, Anomaly and Digest add specialist findings, alerts or summaries; they are not additional weighted terms in this health-score formula.

### Action Governance

Agent findings can create proposed or open actions. The policy layer determines whether a supported action may proceed automatically or must wait for human approval. Approval chains, four-eyes checks, ownership, SLAs, escalations and audit records are used for governed decisions.

A proposal or ticket should not be described as a completed external action unless its execution handler actually ran successfully.

## 5. AI Copilot: SQL, Agents, RAG and Taught Answers

The Copilot routes questions to the evidence source best suited to the request. It combines several distinct answer paths rather than treating every question as a document-search request.

### 5.1 Read-only SQL and Operational Data

- Uses the application database and whitelisted/read-only query logic to answer supported operational questions.
- Handles counts, rankings, comparisons, outlet-level values and other structured metrics.
- Can return a result table and automatically render a chart when the result is suitable.
- Numeric answers should be grounded in the returned database evidence, not generated from guesswork.

### 5.2 Agent-assisted Analysis

- Routes questions that require explanation, prioritisation or recommendations through relevant agent findings.
- Uses the latest decision/agent-cycle evidence or triggers a new cycle when required by the runtime logic.
- Can provide an agent trace showing which specialist agents contributed to the answer.

### 5.3 RAG Knowledge Retrieval and Citations

- Retrieves passages from the built-in knowledge pack and any imported/uploaded documents.
- Uses keyword retrieval (BM25), dense semantic retrieval, hybrid ranking/RRF and a cross-encoder reranker where the relevant models are available.
- Supplies retrieved passages as evidence for the Copilot's response and returns source citations when those passages support the answer.
- Supports user-owned uploaded knowledge with ownership/access checks.

The eight built-in Franchise documents are illustrative sample SOP/policy content stored in `app/kb_pack.py`. They are not a substitute for an organisation's approved policies or official legal/regulatory sources. Add and validate the actual documents required for a real deployment.

### 5.4 Taught Answers

- Unanswered or weakly answered questions can be recorded in the Copilot backlog.
- An administrator can provide a reviewed answer and keywords through Admin → Teach Copilot.
- A taught answer is stored separately from uploaded RAG documents and can be matched to later questions or rephrased queries.
- Taught answers should be reviewed and grounded before being added; a taught answer is not an independent source of legal or regulatory authority.

### 5.5 Copilot Insights and Answer-rate Interpretation

The Admin → Copilot Insights page reports total logged questions, answer routes, unanswered questions, feedback and an Answered exactly (SQL) percentage.

The displayed exact-answer percentage is calculated from the exact and exact+llm route counts divided by the total logged questions.

Do not label this number as overall Copilot accuracy. It measures the share of logged questions served by those exact SQL routes; it does not prove that every answer is factually correct, that every RAG answer is correct, or that every user question was answered.

Record the observed percentage from the final evaluation database and include the test-set size when reporting it.

| Metric | Final Measured Value |
|---|---|
| Questions in evaluation set | [CAPTURE] |
| Exact SQL-route percentage shown in Copilot Insights | [CAPTURE]% |
| Questions routed to agents | [CAPTURE] |
| Questions with retrieved knowledge sources | [CAPTURE] |
| Questions recorded as unanswered | [CAPTURE] |
| Helpful / not-helpful feedback | [CAPTURE] / [CAPTURE] |

## 6. Digital Twin and Simulators

The Digital Twin exposes six Franchise what-if simulators. Each simulator evaluates a scenario against a private simulated snapshot and re-runs the related agent(s); it is intended to leave the live operational database unchanged.

| Simulator | What Can Be Tested | Main Outputs / Agent Connection |
|---|---|---|
| Inventory | Demand changes, supplier delays, demand volatility and outlet selection. | Simulates 100 30-day futures per SKU; analyses fill rate, lost sales, safety buffer and replenishment. Re-runs Inventory. |
| Workforce | Staff absence, overtime capacity and temporary-worker coverage. | Estimates staffing gaps, overtime/temp coverage and workforce consequences. Re-runs Staff. |
| Outlet P&L | Demand change, price change and cost inflation. | Compares profit/margin outcomes and loss-making outlets. Re-runs Outlet and Anomaly. |
| Marketing Budget | Total budget changes and diminishing-return assumptions. | Compares conversion/ROI and channel-level budget allocation. Re-runs Marketing. |
| Reviews and Rating | Negative review share and new review volume. | Estimates rating/CSAT movement, revenue risk and recovery needs. Re-runs Feedback. |
| Audit Readiness | Stricter pass marks, additional violations, fine assumptions and remediation time. | Estimates next-audit failure risk, fine exposure and remediation workload. Re-runs Audit. |

**Simulator Coverage Note:** There are eight agents but six dedicated Franchise simulator tabs. Digest and Anomaly do not have separate simulator tabs in the current SIMDEF configuration; Anomaly is also re-run by the Outlet P&L simulator.

## 7. Architecture

```mermaid
flowchart TD
    U[User] --> UI[Web Dashboard]
    UI --> API[FastAPI Backend]
    API --> AUTH[Authentication and RBAC]
    API --> DB[(SQLite Database)]
    API --> ORCH[Agent Planner and Intelligence Engine]
    ORCH --> AG[Eight Specialist Agents]
    AG --> ACT[Actions, Approvals and Audit Trail]
    API --> COP[AI Copilot]
    COP --> SQL[Read-only SQL]
    COP --> RAG[RAG Knowledge Retrieval]
    COP --> TA[Taught Answers]
    COP --> AG
    API --> DT[Digital Twin Simulators]
    DT --> SIM[Private Scenario Snapshot]
```

### Request and Operational Flow

1. A user signs in and receives permissions from the backend role/capability checks.
2. The dashboard reads authorised operational data from the application API.
3. The worker updates simulated operational signals and schedules or triggers agent cycles.
4. The planner selects agents; the Intelligence Engine combines their findings and calculates the configured health score.
5. Policy rules generate automatic internal actions or proposals that wait for approval.
6. The Copilot routes a question to SQL, agent analysis, RAG or a taught answer and returns the evidence available for that route.
7. Actions, approvals and relevant account operations are recorded for auditability.

## 8. Technology Stack

| Layer | Technology | Purpose in this Project |
|---|---|---|
| Runtime / Notebooks | Python, Google Colab | Notebook-based setup and execution environment. |
| Web API | FastAPI, Uvicorn | Serves the web application and JSON/API routes. |
| Frontend | HTML, CSS, JavaScript | Dashboard, forms, charts, tables and interactive pages. |
| Data Store | SQLite | Stores users, operational records, agent runs, approvals, Copilot activity, taught answers and knowledge chunks. |
| Agent Orchestration | LangGraph and Python agent modules | Coordinates agent selection, re-planning and decision flow. |
| Machine Learning | scikit-learn, NumPy, pandas, SciPy | Outlet/customer clustering, attrition model, anomaly checks and data calculations. |
| Sentiment | VADER | Sentiment analysis for customer feedback. |
| Language Model | Qwen 2.5 Instruct family | Generates evidence-grounded Copilot explanations when CUDA and the LLM are ready. |
| Translation | NLLB-200 distilled 600M | Translates supported multilingual Copilot inputs and outputs. |
| Retrieval | BM25, Sentence Transformers, hybrid ranking/RRF | Retrieves relevant knowledge-base passages. |
| Reranking | Cross-Encoder | Re-ranks candidate passages for relevance. |
| PDF and Reporting | pdfplumber, ReportLab, Matplotlib | Reads uploaded PDFs and generates reports/charts. |
| Model Hosting | Hugging Face Transformers / Hub | Downloads, caches and loads model weights and tokenizers. |
| Containerisation | Docker, Docker Compose, NVIDIA Container Toolkit support | Packages the app and its dependencies and exposes NVIDIA GPU resources to the container. |
| Persistence | Docker named volumes / Google Drive in Colab | Persists SQLite data, model cache and, in the Colab notebook configuration, selected Drive data. |

## 9. Repository Structure

The repository is organised by internship milestone. The root README and screenshot evidence are maintained at the repository root; the Docker application is under Milestone-4/.

```text
infosys-franchise-ai/
├── README.md
├── LICENSE
├── Milestone 1/
├── Milestone-2/
├── Milestone-3/
├── Milestone-4/
│   ├── app/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── docker-compose.gpu.yml
│   ├── docker-entrypoint.sh
│   ├── requirements.txt
│   ├── .env.example
│   ├── .gitignore
│   ├── .dockerignore
│   ├── README.md
│   └── taught_questions_expanded.csv
├── screenshots/
│   └── README.md
└── presentation/
    └── README.md
```

The Docker database and Hugging Face cache are held in named volumes and are not part of the Git repository. The `taught_questions_expanded.csv` file is a teaching dataset, not a SQLite database and not proof that those records have already been imported into a particular deployment.

## 10. Run in Google Colab

The submitted application notebook contains the Colab launch path. Use the final application notebook from the project submission. If it is not yet present in the GitHub tree, add the final cleaned notebook under `Milestone-4/notebooks/` before evaluation and update the link below.

**Final Application Notebook:** [ADD GITHUB LINK TO THE CLEANED FINAL NOTEBOOK]

### 10.1 Open and Configure the Notebook

1. Open the final application notebook in Google Colab.
2. Select Runtime → Change runtime type.
3. Select a GPU runtime (T4 or better is recommended for the LLM path).
4. Open Runtime → Run all and allow the setup/install cells to finish.
5. When prompted, authorise Google Drive access. The notebook's launch configuration uses `PERSIST=True` and `USE_DRIVE=True` to mount Drive for persistence and the configured RAG corpus path.
6. Add any optional credentials through Colab Secrets rather than writing them into notebook cells.
7. Allow the FastAPI server to start and the model manager to initialise its models in the background.
8. Open the Colab proxy URL printed by the notebook's final application/link cell.

### 10.2 Colab Secrets

Only configure integrations you intend to use. Secret names supported by the notebook/configuration include:

| Secret | Used For |
|---|---|
| `HF_TOKEN` | Optional Hugging Face authentication / model access. |
| `EMAIL_ID` | Optional Gmail sender for configured notifications. |
| `EMAIL_PASSWORD` | Gmail App Password for SMTP; never use a normal account password in notebook source. |
| `NGROK_AUTHTOKEN` | Optional public tunnel fallback if the Colab proxy is unavailable. |
| `SLACK_WEBHOOK_URL` | Optional Slack notification integration. |
| `TEAMS_WEBHOOK_URL` | Optional Microsoft Teams webhook integration. |
| `TWILIO_SID`, `TWILIO_TOKEN`, `TWILIO_FROM` | Optional Twilio SMS integration. |
| `JWT_SECRET_KEY` | Optional explicit JWT signing secret. |

Do not print secret values and do not save them in notebook outputs.

### 10.3 Colab Persistence and Knowledge-base Loading

The current notebook launch cell sets `PERSIST=True` and `USE_DRIVE=True`, mounts Google Drive and configures the persistent database directory.

The application can import Drive-built knowledge chunks from its configured `FranchiseOps_AI/synthetic_kb` path. If a newer RAG corpus is generated, use the Admin knowledge-base import/reload function and verify the imported chunk count in the application.

### 10.4 First-start Expectations

The UI may become available before every model has finished downloading and loading. Use Admin → GPU & models to see each model's state. Keep the Colab runtime active until downloads and initialisation finish; a runtime reset can interrupt model loading.

## 11. Run with Docker

The Docker deployment is the preferred repeatable local run path. The commands below use Windows PowerShell, Docker Desktop and the WSL 2 backend. Run Compose commands from `Milestone-4/`, where `docker-compose.yml` is located.

**Deployment Status:** Docker deployment was successfully completed and the application container was started. GPU-accelerated model execution depends on compatible host hardware and Docker GPU configuration; only list FULL/LITE as tested when the corresponding hardware run and evidence have been captured.

### 11.1 Prerequisites

- Git for Windows.
- Docker Desktop with the WSL 2 backend enabled.
- WSL 2 installed and updated.
- Optional: A current NVIDIA Windows driver and Docker Desktop GPU access configured for WSL 2, if GPU acceleration is required.
- Internet access and several GB of free disk space for Python packages and model downloads.

Check the local tools:

```powershell
wsl --status
docker version
docker compose version

# Optional: run this only when an NVIDIA GPU is available
nvidia-smi
```

`docker version` must show both Client and Server information. `nvidia-smi` should identify the host NVIDIA GPU.

### 11.2 Clone the Repository

```powershell
cd "$env:USERPROFILE\Desktop"
git clone https://github.com/Dhanush-R-13/infosys-franchise-ai.git
cd ".\infosys-franchise-ai\Milestone-4"
```

Confirm the Docker files exist:

```powershell
Get-ChildItem -Force
```

### 11.3 Create the Local Environment File

```powershell
Copy-Item .env.example .env
notepad .env
```

Set a private administrator password and check the local port. The example file contains defaults intended for a demonstration setup; replace them before using real user data or exposing the app outside localhost.

Important variables:

| Variable | Purpose |
|---|---|
| `APP_PORT` | Host port, default 8000. |
| `DATA_VOLUME_NAME` | Optional exact name of an existing Docker database volume to reuse. Leave blank for the Compose default volume. |
| `DEMO_MODE` | Creates demo users on initial database setup when enabled. |
| `ADMIN_EMAIL_ID` | Email associated with the configured admin username. |
| `ADMIN_PASSWORD` | Password synchronised to the configured admin account if admin sync is enabled. |
| `SYNC_ADMIN_ACCOUNT` | When 1, re-synchronises the admin account at container startup. |
| `HF_TOKEN` | Optional Hugging Face token. |
| `LLM_MODEL` | Optional override of the automatic model choice; use only when the GPU has sufficient memory. |
| `NLLB_MODEL` | Translation model identifier. |
| `JWT_SECRET_KEY` | Optional fixed signing secret; if blank, the application uses its persisted generated secret path. |
| `EMAIL_ID`, `EMAIL_PASSWORD` | Optional SMTP notification credentials. |
| `SLACK_WEBHOOK_URL`, `TEAMS_WEBHOOK_URL` | Optional messaging integration endpoints. |
| `TWILIO_SID`, `TWILIO_TOKEN`, `TWILIO_FROM` | Optional SMS integration settings. |

**Admin Sync Note:** With `SYNC_ADMIN_ACCOUNT=1`, the configured Admin email/password/role are applied each time the container starts. If an Admin changes their password in the UI, that UI change may be overwritten on the next container start. After initial setup, set `SYNC_ADMIN_ACCOUNT=0` if you want UI password changes to remain effective, then recreate the app container:

```powershell
docker compose up -d --force-recreate app
```

### 11.4 Build and Launch

```powershell
docker compose config --quiet
docker compose up --build -d
docker compose ps
docker compose logs -f app
```

Press Ctrl+C to stop following logs; this does not stop the container.

Open:

`http://localhost:8000`

If `APP_PORT` was changed, use `http://localhost:<APP_PORT>`.

### 11.5 Verify Application Health and Optional GPU Access

```powershell
Invoke-RestMethod http://localhost:8000/api/health | ConvertTo-Json -Depth 8
```

Check PyTorch CUDA from inside the app container:

```powershell
docker compose exec app python -c "import torch; print('CUDA available:', torch.cuda.is_available()); print('GPU:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'No CUDA GPU')"
```

Check the NVIDIA device:

```powershell
docker compose exec app nvidia-smi
```

Check image and resource usage:

```powershell
docker images franchiseops-ai
docker stats --no-stream
```

Open Admin → GPU & models to inspect model states (pending, downloading, loading, warming, ready or failed). A working web page does not mean every AI model has finished loading.

### 11.6 Persistent Data

The Compose project uses named volumes:

| Volume | Mount Path | Contents |
|---|---|---|
| `franchiseops_ai_docker_franchiseops_data` (default explicit name) | `/data` | SQLite database and persisted runtime state/secrets. |
| Compose-managed `franchiseops_hf_cache` | `/models/huggingface` | Hugging Face model downloads and cache. |

Rebuilding the image, restarting the app or running `docker compose down` does not normally delete named volumes. Do not run `docker compose down -v` unless you intentionally want to delete the stored database and model cache.

If migrating from an earlier deployment, identify the existing `/data` volume first:

```powershell
docker ps -a
docker inspect franchiseops-ai-notebook --format '{{range .Mounts}}{{if eq .Destination "/data"}}{{.Name}}{{end}}{{end}}'
```

If the second command returns a volume name, put that exact name in `.env` as `DATA_VOLUME_NAME` before starting this Compose project. Verify that the expected accounts and data are visible before removing any old deployment.

### 11.7 Useful Lifecycle Commands

```powershell
# Start the existing deployment
docker compose up -d

# Stop containers and the Compose network without deleting named volumes
docker compose down

# Restart the app
docker compose restart app

# Rebuild after source changes
docker compose up -d --build

# Recreate after environment-variable changes
docker compose up -d --force-recreate app

# Show the last 100 log lines
docker compose logs --tail 100 app

# Open a shell in the container
docker compose exec app bash

# Show current services
docker compose ps
```

## 12. Hardware Profiles: FULL, LITE and OFF

The evaluation checklist asks for FULL, LITE and OFF deployment profiles. These describe the available hardware configurations; they should not be presented as three separately selectable application settings unless a mode selector has actually been implemented. In the current code, the Qwen model is selected automatically from the GPU VRAM reported by PyTorch.

| Profile | Hardware Guidance | Current Model Behaviour | What Can Be Demonstrated |
|---|---|---|---|
| FULL | NVIDIA GPU with at least 22 GB VRAM recommended by the current model ladder. | Attempts Qwen2.5-7B-Instruct and falls back to 3B if required. | Full GPU LLM path, subject to available memory and successful model initialisation. |
| LITE | NVIDIA GPU with less than 22 GB VRAM. | 8–under 22 GB: tries 3B then 1.5B; under 8 GB: tries 1.5B then 0.5B. | Reduced-size LLM path for lower-memory GPUs; actual performance depends on memory pressure. |
| OFF | No CUDA GPU / CPU-only execution. | The LLM loader does not load the LLM when CUDA is unavailable; supported non-LLM paths may use CPU. | Web app, database and supported non-LLM functionality; GPU LLM generation is unavailable. |

**Important Evaluation Note:** Record the profile that was actually tested on the evaluation machine. If FULL or LITE hardware was unavailable, mark that profile as **Not tested — compatible GPU unavailable**. Do not use simulated screenshots or report unmeasured performance. OFF mode must not be described as having full LLM Copilot generation.

### 12.1 Run with Docker — GPU Profiles (FULL / LITE)

Run these commands from `Milestone-4/`. The GPU Compose file must contain the NVIDIA device reservation and the application selects the model based on detected VRAM.

```powershell
# FULL or LITE: build and start with GPU support
docker compose -f docker-compose.yml -f docker-compose.gpu.yml config --quiet
docker compose -f docker-compose.yml -f docker-compose.gpu.yml up --build -d
docker compose -f docker-compose.yml -f docker-compose.gpu.yml ps

# Check GPU visibility inside the container
docker compose -f docker-compose.yml -f docker-compose.gpu.yml exec app nvidia-smi

docker compose -f docker-compose.yml -f docker-compose.gpu.yml exec app python -c "import torch; print('CUDA available:', torch.cuda.is_available()); print('GPU:', torch.cuda.get_device_name(0) if torch.cuda.is_available() else 'No CUDA GPU')"
```

For FULL, use a compatible GPU with sufficient VRAM for the larger model. For LITE, use a supported lower-VRAM NVIDIA GPU. The selected model and actual loaded state should be captured from Admin → GPU & models.

### 12.2 Run with Docker — OFF / CPU-only

```powershell
# CPU-only: use the base Compose file without the NVIDIA GPU override
docker compose up --build -d
docker compose ps
docker compose logs --tail 100 app
```

If the base `docker-compose.yml` itself contains an NVIDIA device reservation, remove that reservation for the CPU-only test before running the commands. Confirm the application health endpoint and Admin → GPU & models page. In OFF mode the web application and supported non-LLM functions can run, but the current LLM loader does not provide GPU LLM generation.

## 13. Roles and Demo Accounts

The current Franchise configuration defines five roles. Menu visibility is role-specific and server-side capability checks protect privileged APIs.

| Role | Typical Access in the Current Application |
|---|---|
| Admin | Full application menu; user/role management, system/runtime checks, data governance, audit log, Copilot teaching and insights, autonomy/decision configuration. |
| Franchise Owner | Cross-outlet operational view, operations, approvals, reports, notifications, Digital Twin, Copilot and configured data-feed access; no unrestricted Admin-only controls. |
| Store Manager | Outlet-scoped operations including Workforce, Outlets, Inventory, Feedback, Audit, Approvals, Reports, Notifications, Digital Twin, Copilot and profile/command pages. |
| Staff | Limited Copilot, Approvals, Notifications, Profile and Command Center access, as allowed by assigned permissions. |
| Customer | Limited Copilot, Feedback/Sentiment and Profile access. |

### 13.1 Demo Accounts

With `DEMO_MODE=1`, the current Franchise setup seeds these non-admin demonstration accounts on database initialisation:

| Demo Username | Demo Email | Role | Password Handling |
|---|---|---|---|
| owner | owner@infosys.com | Franchise Owner | Demo-only password; obtain/reset locally. |
| manager | manager@infosys.com | Store Manager | Demo-only password; obtain/reset locally. |
| staff | staff@infosys.com | Staff | Demo-only password; obtain/reset locally. |
| customer | customer@infosys.com | Customer | Demo-only password; obtain/reset locally. |
| admin | Value of `ADMIN_EMAIL_ID` in `.env` | Admin | Password is configured only in the local `.env`; do not place it in GitHub. |

These are demo accounts only. They are not production credentials. Do not publish passwords, security answers, OTPs or real user details in the README, screenshots or notebook outputs. The admin account is synchronised from `.env` when `SYNC_ADMIN_ACCOUNT=1`.

**Last-admin Safeguard:** The backend prevents the final remaining Admin account from being demoted or deleted. If an Admin must be removed, promote another authorised account first.

## 14. Knowledge Base and Copilot Teaching Data

### 14.1 Knowledge Base Contents

The current code includes 8 built-in Franchise sample SOP/policy documents in `Milestone-4/app/kb_pack.py`, covering:

1. Inventory and reorder policy.
2. Staffing, overtime and attrition policy.
3. Food safety and FSSAI compliance.
4. Customer service and CSAT standard.
5. Marketing campaign and discount guardrails.
6. Outlet performance and health score.
7. Incident escalation and approval matrix.
8. Data privacy and employee records.

These sample documents are illustrative project content. Additional PDFs or structured corpus exports can be added through the Knowledge Base interface or the supported import flow. The actual indexed document/chunk count depends on what has been loaded into the current deployment's database and should be captured from the Admin knowledge-base screen during evaluation.

### 14.2 260-row Taught-question Dataset

The repository includes:

`Milestone-4/taught_questions_expanded.csv`

The committed CSV currently contains 260 question/answer rows (261 lines including its header). It has the columns `question`, `answer`, `keywords`, `added_by` and `when`.

**Important:** The CSV is not automatically part of a newly created SQLite database merely because it is present in GitHub. Import it through Admin → Teach Copilot → Import CSV after starting the application, then verify the count in the UI.

The current UI's progress indicator uses a goal of 200; therefore, the expected evaluation evidence can show 200 / 200 when at least 200 valid questions have been imported, while the source CSV contains 260 rows. Do not claim that a fresh database already contains 260 taught answers until the import has been completed and checked.

### 14.3 How to Import the Teaching CSV

1. Start the Docker application and sign in as Admin.
2. Open Admin → Teach Copilot.
3. Select Import CSV.
4. Choose `Milestone-4/taught_questions_expanded.csv` from the cloned repository.
5. Complete the import and inspect the success message.
6. Verify Taught so far, the taught-questions table and Admin → Copilot Insights.
7. Re-ask a sample of imported questions to confirm that taught-answer matching works.

Use the exact supported headers required by the import endpoint. Keep a backup of the database before bulk changes. If the UI import is unavailable or errors, record the actual failure and use a tested migration path; do not edit SQLite files manually without a backup.

### 14.4 Taught Questions by Topic

The committed teaching CSV contains 260 question/answer rows. The exact topic distribution should be counted from the final CSV or the imported Admin teaching table; do not infer category totals from the overall row count. Fill in the topic counts after checking the dataset.

| Topic | Number of Taught Questions |
|---|---:|
| Inventory and replenishment | [COUNT] |
| Workforce and staffing | [COUNT] |
| Outlet performance and operations | [COUNT] |
| Marketing and campaigns | [COUNT] |
| Audit, compliance and food safety | [COUNT] |
| Customer feedback and sentiment | [COUNT] |
| Approvals, policies and escalation | [COUNT] |
| General franchise operations / other | [COUNT] |
| **Total** | **260** |

### 14.5 Report the Answer Rate Honestly

Capture the live Admin → Copilot Insights values immediately before evaluation. Report the dashboard's exact displayed metric label and the number of logged questions.

Do not convert the taught-question count into an answer-accuracy percentage. To compare before and after teaching, use the same fixed evaluation questions, the same grading criteria and the same runtime conditions.

| Evaluation Measure | Before Teaching | After Teaching |
|---|---:|---:|
| Questions in the fixed evaluation set | [CAPTURE] | [CAPTURE] |
| Correctly answered questions | [CAPTURE] | [CAPTURE] |
| Answer rate (correct / total × 100) | [CAPTURE]% | [CAPTURE]% |
| Unanswered questions | [CAPTURE] | [CAPTURE] |
| Questions answered from taught-answer route | [CAPTURE] | [CAPTURE] |

Also capture the Admin → Copilot Insights values and preserve the metric's exact label. The displayed “Answered exactly (SQL)” percentage is a SQL-route measure, not overall Copilot accuracy. A valid before/after answer-rate claim requires a fixed test set and manual or otherwise documented grading against verified expected answers.

## 15. Model Performance and Copilot Evaluation

Measure these values on the actual machine and deployment being demonstrated. Repeat each test consistently and record the model name, hardware, number of runs and whether the measurement includes first-time model download.

| Profile Tested | GPU / VRAM or CPU | Model Loaded | Model Load Time | Memory Used | Seconds per Answer | Status |
|---|---|---|---:|---:|---:|---|
| FULL | [CAPTURE] | [CAPTURE] | [CAPTURE] | [CAPTURE] | [CAPTURE] | Not tested — compatible GPU unavailable unless later verified |
| LITE | [CAPTURE] | [CAPTURE] | [CAPTURE] | [CAPTURE] | [CAPTURE] | Not tested — compatible GPU unavailable unless later verified |
| OFF | CPU / laptop hardware | LLM not loaded | N/A | [CAPTURE] | N/A for LLM answers | Tested — OFF is the working profile on the current laptop; capture measured memory if required |

Do not estimate or invent load times, memory use or response latency. State whether memory means container RAM, system RAM or GPU VRAM. For answer latency, record the number of questions and whether the value is an average, median or individual measurement.

In OFF mode, do not report seconds per LLM answer because the LLM is not loaded.

## 16. Screenshot Evidence

Save every final screenshot under the repository-root `screenshots/` directory. Use the filenames below or update the image paths in this table to match your files.

**Evidence Status:** The filenames below are an evidence checklist, not a claim that screenshots are already committed. Add the actual images before evaluation; otherwise GitHub will display missing-image placeholders.

### 16.1 Authentication and Access Control

| Screenshot | Caption |
|---|---|
| Login screen | **01 — Login:** Shows the sign-in page and the entry point for authenticated, role-based access. Use a demo account and conceal passwords. |
| Registration screen | **02 — Registration:** Shows self-registration and the restricted default role behaviour. Do not expose real personal details. |
| User profile screen | **03 — User Profile:** Shows the signed-in user's profile and permitted account details. |
| Forbidden 403 action | **04 — Forbidden Action (HTTP 403):** Shows a lower-privileged role attempting a protected operation and being denied by the backend. |

### 16.2 Home Dashboard and Every Main Menu Page

| Screenshot | Caption |
|---|---|
| Command Center home dashboard | **05 — Home / Command Center:** Shows network-level KPIs, outlet health, open tickets, alerts and operational summaries. |
| AI Copilot page | **06 — AI Copilot:** Shows the Copilot interface and its question/answer workflow. |
| Approvals page | **07 — Approvals:** Shows queued proposals, approver actions and approval status. |
| Workforce page | **08 — Workforce / Agent 1:** Shows employee, attendance, overtime and attrition-risk analysis. |
| Outlets page | **09 — Outlets / Agent 2:** Shows outlet performance tiers, health metrics and outlet drill-down. |
| Inventory page | **10 — Inventory / Agent 3:** Shows stock levels, cover, replenishment risk and reorder signals. |
| Marketing page | **11 — Marketing / Agent 4:** Shows campaign performance, ROI and customer-segment views. |
| Feedback page | **12 — Sentiment / Feedback / Agent 5:** Shows ratings, sentiment and recurring customer-complaint themes. |
| Audit page | **13 — Audit / Agent 6:** Shows inspection scores, compliance findings and corrective-action status. |
| Digital Twin page | **14 — Digital Twin:** Shows the scenario-lab entry point and its available what-if simulations. |
| Reports page | **15 — Reports:** Shows report generation and available operational summaries. |
| Notifications page | **16 — Notifications:** Shows in-app notification and alert history. |
| Live outlet map | **17 — Live Map:** Shows outlet locations, health indicators and map-based operational context. |
| Data Feed Center | **18 — Data Feed Center:** Shows the configured ingestion options and feed status. Do not include active API keys. |
| Admin page | **19 — Admin:** Shows the administrator area and its runtime, access, knowledge and governance tabs. |

### 16.3 Agent Executions and Simulator Results

Capture at least one completed run/result for each of the eight agents. Capture the six simulator tabs separately; Digest and Anomaly do not have dedicated simulator tabs in the current build.

| Screenshot | Caption |
|---|---|
| Outlet agent run | **20 — Outlet Agent Run:** Shows a successful outlet-agent execution and the resulting tier/health findings. |
| Inventory agent run | **21 — Inventory Agent Run:** Shows stock-cover/demand analysis and any replenishment recommendation produced. |
| Staff agent run | **22 — Staff Agent Run:** Shows workforce risk, attendance or overtime findings. |
| Marketing agent run | **23 — Marketing Agent Run:** Shows campaign/segment analysis and recommendations. |
| Audit agent run | **24 — Audit Agent Run:** Shows inspection classification and corrective-action findings. |
| Feedback agent run | **25 — Feedback Agent Run:** Shows sentiment and customer-issue analysis. |
| Anomaly agent run | **26 — Anomaly Agent Run:** Shows the anomaly findings and the operational signals that were flagged. |
| Digest agent run | **27 — Digest Agent Run:** Shows the generated management/weekly digest or corresponding digest event. |
| Inventory simulator | **28 — Inventory Simulator:** Shows demand/lead-time scenario inputs and simulated fill-rate, lost-sales or reorder outputs. |
| Workforce simulator | **29 — Workforce Simulator:** Shows absence/overtime/temp-cover scenario and workforce impact outputs. |
| Outlet P&L simulator | **30 — Outlet P&L Simulator:** Shows demand, price and cost assumptions and simulated outlet profit/margin outcomes. |
| Marketing simulator | **31 — Marketing Budget Simulator:** Shows diminishing-return settings and channel allocation/conversion results. |
| Sentiment simulator | **32 — Reviews and Rating Simulator:** Shows negative-review assumptions and projected rating/CSAT/recovery effects. |
| Audit readiness simulator | **33 — Audit Readiness Simulator:** Shows inspection-risk assumptions, expected fines and remediation estimates. |

### 16.4 Actions, Approvals and Audit Trail

| Screenshot | Caption |
|---|---|
| Agent actions | **34 — Agent Actions:** Shows the action/ticket queue generated from agent findings, including severity and status. |
| Approval workflow | **35 — Approval Workflow:** Shows the approver, decision, policy gate and resulting action status. |
| Audit log | **36 — Audit Log:** Shows auditable user/action events, actors, targets and timestamps. |

### 16.5 Admin, Copilot and Knowledge-base Evidence

| Screenshot | Caption |
|---|---|
| Admin dashboard | **37 — Admin Dashboard:** Shows the administrator's operational and system-management area. |
| System check | **38 — System Check:** Shows the runtime, database, model and service diagnostics from the running deployment. |
| Users and access | **39 — Users & Access / Roles:** Shows the table-first account-management view and role assignments. Conceal private email addresses where needed. |
| Teach Copilot 200 of 200 | **40 — Teach Copilot (200 / 200):** Shows the live database's teaching counter after importing and validating at least 200 valid entries. |
| Copilot insights | **41 — Copilot Insights:** Shows logged questions, exact SQL-route share, route distribution, unanswered backlog and feedback. State the denominator when reporting a percentage. |
| Copilot SQL answer with chart | **42 — Copilot SQL Answer with Chart:** Shows a numeric answer grounded in live database data, its result and an automatically generated chart. |
| Copilot answer with cited sources | **43 — Copilot Answer with Sources:** Shows a document-grounded answer and expanded citations whose source passages support the claims. |
| Copilot taught answer | **44 — Copilot Taught Answer:** Shows a question being answered through the saved taught-answer store. |
| Copilot I don't know | **45 — Copilot Does Not Know:** Shows the system declining to invent an answer when the available data and documents do not support one. |
| Translated Copilot question | **46 — Translated Question:** Shows a non-English query being detected/translated and processed, with the final response language visible. |
| Knowledge base documents | **47 — Knowledge Base Documents:** Shows available knowledge documents, their source metadata and document-level organisation. |
| Knowledge base chunks | **48 — Knowledge Base Chunks:** Shows indexed passages/chunks and source attribution. Include the actual count visible in the running database. |

### 16.6 Docker Deployment and Evaluation Artefacts

| Screenshot | Caption |
|---|---|
| Docker compose ps | **49 — Docker Compose Services:** Shows `docker compose ps` and the application service running/healthy. |
| Docker images | **50 — Docker Images:** Shows the built FranchiseOps AI image and its tag/size. |
| System check FULL profile | **51 — FULL Hardware Profile:** Capture only on a machine meeting the FULL model-ladder requirements; otherwise mark not tested / hardware unavailable. |
| System check LITE profile | **52 — LITE Hardware Profile:** Capture only on a compatible lower-VRAM NVIDIA GPU; otherwise mark not tested / hardware unavailable. |
| System check OFF profile | **53 — OFF / CPU-only Profile:** Shows CUDA unavailable and accurately reports that the LLM path is unavailable in this mode. |
| Docker stats | **54 — Docker Stats:** Shows container CPU, memory, network and block I/O usage during a representative run. |
| GitHub repository | **55 — GitHub Repository:** Shows the public repository with the milestone folders, root README, licence and final screenshots. |
| Final presentation slides | **56 — Final Slides:** Shows the final evaluation presentation title/overview slide. Also commit the complete PPTX and exported PDF under `presentation/`. |

## 17. Python Dependencies

The pinned packages are in `Milestone-4/requirements.txt`. PyTorch is installed separately in the Dockerfile from the CUDA 12.4 wheel index; it is therefore not repeated in requirements.txt.

| Package | Purpose |
|---|---|
| fastapi | Defines the web application and HTTP API routes. |
| uvicorn[standard] | Runs FastAPI as an ASGI application. |
| python-multipart | Handles multipart form and file uploads. |
| PyJWT | Signs and verifies JWT-based authentication/session tokens. |
| pandas | Tabular data processing, aggregation and reporting. |
| numpy | Numerical arrays and vectorised calculations. |
| scikit-learn | Clustering, classification, anomaly detection and ML utilities. |
| scipy | Scientific/statistical calculations used by the application and models. |
| vaderSentiment | Lexicon-based sentiment analysis for customer feedback. |
| pdfplumber | Extracts text from uploaded PDF documents. |
| reportlab | Generates PDF reports. |
| langgraph | Supports graph-based agent orchestration/workflows. |
| langdetect | Detects language for multilingual question handling. |
| requests | Makes synchronous HTTP requests to configured services/feeds. |
| httpx | Makes asynchronous HTTP requests where required. |
| transformers | Loads tokenizers and transformer models including Qwen and NLLB. |
| accelerate | Supports model placement and efficient Hugging Face inference setup. |
| bitsandbytes | Provides optional low-bit model quantisation support where compatible. |
| sentence-transformers | Creates text embeddings and runs the cross-encoder reranker. |
| sentencepiece | Tokenisation dependency for supported multilingual models. |
| hf_transfer | Accelerates eligible Hugging Face model downloads. |
| matplotlib | Generates plots/charts used by analytics and reports. |
| huggingface_hub | Downloads and manages Hugging Face model files and caches. |
| prophet | Provides time-series forecasting functionality where used. |
| Pillow | Image loading and processing utility. |
| tabulate | Formats tabular output for readable text/console reports. |

**System-level Dependencies:** The Dockerfile installs the CUDA runtime base and operating-system/build libraries required by Python packages. The Docker image also installs PyTorch 2.5.1 from the CUDA 12.4 wheel index. NVIDIA host drivers and Docker GPU passthrough are separate host prerequisites.

## 18. What Was Built

The project evolved through the internship milestones into the current application and deployment package.

- A franchise operations dashboard with role-aware pages for outlet, inventory, workforce, marketing, audit and customer feedback operations.
- Eight operational agents and an Intelligence Engine that combines findings, risk labels, outlet health and action proposals.
- A policy-aware action process with approval routing, role checks, escalation and audit history.
- A Copilot that routes questions across read-only SQL, agent analysis, RAG evidence and administrator-taught answers; it can return tables/charts and source citations where supported.
- A knowledge-base pipeline with built-in sample SOPs, document upload/import, hybrid retrieval and source-aware chunks.
- An administrator teaching workflow and a committed CSV containing 260 Q&A rows.
- Six Digital Twin simulators for operational what-if analysis.
- User registration, profiles, roles, account management and last-Admin protection.
- A Docker image and Compose deployment with CUDA/PyTorch support, GPU visibility, persistent SQLite data and Hugging Face model caching.
- A table-first Users & access interface and light-theme styling for account administration.
- Root-level documentation and evaluation screenshot inventory.

## 19. Team and Mentor

The following contribution summary reflects the milestone contribution notes and the work recorded during project development. Confirm spelling, official titles and individual ownership with the team before final submission.

| Team Member | Role / Focus | Contribution |
|---|---|---|
| Dhanush R | RAG sources, Docker deployment and platform documentation | Added/organised RAG source coverage; worked on Docker packaging, CUDA/GPU deployment, persistent storage, Admin safeguards, and deployment documentation. |
| Ajay D | AI Copilot | Worked on Copilot tuning and answer behaviour. |
| Nishanth | Agent simulation and integration | Improved agent simulations and integrated the Milestone-2 work into the combined application. |
| Mogitha B | Copilot teaching and domain Q&A | Prepared and taught 200+ questions that the Copilot had previously been unable to answer. |
| Nuthi Sathwika | UI Enhancement & Presentation | UI enhancement and presentation. |

**Mentor:** Mohamed Sipli M

## 20. Problems Faced and Resolutions

### 20.1 What Was Tuned

Document only changes that were actually made and verified in the submitted build. The current project documentation identifies the following areas of tuning; add concrete before/after evidence where available.

| Area Tuned | What Was Changed | Evidence / Measured Effect |
|---|---|---|
| Copilot routing | Separated read-only SQL, agent analysis, RAG retrieval and taught-answer paths. | [ADD VERIFIED EXAMPLE / METRIC] |
| Knowledge retrieval | BM25 and dense retrieval with hybrid ranking/RRF; cross-encoder reranking where models are available. | [ADD VERIFIED RETRIEVAL TEST] |
| Copilot teaching | Added administrator-reviewed question/answer entries through Teach Copilot. | 260 rows in the committed CSV; imported count must be verified in the running database. |
| Model loading | Automatic Qwen model selection based on detected GPU VRAM, with smaller fallbacks. | [ADD ACTUAL MODEL / LOAD-TIME MEASUREMENTS] |
| Docker persistence | Named volumes for application data and Hugging Face model cache. | [ADD VERIFIED VOLUME / RESTART TEST] |

### 20.2 Problems Encountered and Resolutions

| Problem Encountered | Engineering Response / Current Handling |
|---|---|
| Notebook runtimes are temporary and can reset. | Colab uses Google Drive persistence for configured database and knowledge data; Docker uses named volumes for `/data` and the Hugging Face cache. |
| AI model downloads make first startup slow. | Model downloads and loading occur in the background; model states are exposed in Admin → GPU & models. The Hugging Face cache is persistent in Docker. |
| GPU VRAM varies between development machines. | `gpu.py` selects a Qwen model ladder from detected VRAM and has smaller fallbacks. The 6 GB RTX 4050 uses the 1.5B/0.5B fallback path. |
| Operational questions can require different evidence sources. | The Copilot separates read-only SQL, agent analysis, document retrieval and taught-answer matching. |
| Generated language-model responses can be unsupported. | Copilot responses are constrained by database/agent/document evidence and can respond that the answer is not available when evidence is missing. Verify citations against their source passages. |
| Operational actions can have financial or customer impact. | Actions can be routed through policy gates and human approval; audit history records relevant decisions. |
| Accidental demotion or deletion of the only Admin could lock out administration. | Server-side last-Admin protections prevent demoting/deleting the final Admin. |
| Local Docker data can be lost if volumes are removed. | Database and model cache are stored in named volumes; normal stop/rebuild commands are documented separately from destructive volume deletion. |

## 21. Limitations and Future Work

### Current Limitations

- Default operational records are seeded or simulated. Production POS, HR, inventory and marketing data require real feed configuration and validation.
- The eight built-in Franchise knowledge documents are illustrative sample SOPs. They should be replaced or supplemented with organisation-approved policies before real use.
- The 260-row teaching CSV must be imported into each target database; GitHub does not store the live taught-answer database.
- The exact SQL percentage in Copilot Insights is not an overall answer-quality metric. A separately graded, versioned test set is required for accuracy claims.
- Eight agents are implemented, while the current Digital Twin has six dedicated simulator tabs; Digest and Anomaly do not each have their own simulator page.
- GPU memory is shared by the LLM, translation, embedding and reranking models; successful startup depends on model size, concurrent workload and available VRAM.
- Email, Slack, Teams and SMS notifications require external credentials/integrations and are not automatically active in a fresh clone.

### Future Work

- Build a repeatable Copilot evaluation harness covering SQL correctness, retrieval recall, citation faithfulness, taught-answer matching and refusal behaviour.
- Expand integration adapters for real POS, HR, stock, CRM and accounting systems with schema mapping, validation, idempotency and error recovery.
- Expand the knowledge corpus with approved documents, source/version metadata, refresh scheduling and an evaluation set independent of the corpus.
- Add separate simulator coverage for Digest/Anomaly only if those scenarios are genuinely implemented and validated.
- Evaluate a managed relational database and external vector store for multi-user and larger-scale deployments.
- Add automated tests, CI workflows, structured monitoring, backup/restore exercises and production security reviews.

## 22. Licence

This project is distributed under the MIT License. See the repository's `LICENSE` file for the full licence text. Third-party model weights, datasets, source documents and bundled assets may have their own licences and usage conditions; review those separately before redistribution or production use.

---

**Deployment Instructions:** `Milestone-4/README.md`

**Teaching Data:** `Milestone-4/taught_questions_expanded.csv`
