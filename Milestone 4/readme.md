# FranchiseOps AI – Milestone 4

## 1. Overview
Milestone 4 focuses on Docker deployment, execution-mode testing, AI Copilot knowledge enhancement, and application verification for the FranchiseOps AI system.

## 2. Project Structure

```text
Milestone4/
├── Dockerfile
├── docker-compose.yml
├── docker-compose.gpu.yml
├── entrypoint.sh
├── .dockerignore
├── .env.example
├── requirements.txt
├── taught_questions.csv
├── README.md
├── Presentation.pptx
├── Presentation.pdf
├── CPU_Optimization.ipynb
├── GPU_Optimization.ipynb
├── alts.py
├── analyst.py
├── authx.py
├── blocks.py
├── config.py
├── copilot.py
├── copilot_pro.py
├── data_feeder.py
├── db.py
├── domain_franchise.py
├── entities.py
├── gpu.py
├── hardening.py
├── intent_router.py
├── kb_pack.py
├── lang_pack.py
├── live_engine.py
├── live_rbac.py
├── llm_engine.py
├── screenshots/
│   ├── docker_status.png
│   ├── docker_resources.png
│   ├── docker_images.png
│   ├── application.png
│   ├── off_mode.png
│   └── taught_questions.png
└── [other project files, if present]
```

**Note:** All application Python files are placed directly inside `Milestone4/`; there is no separate `app/` folder.
```

## 3. Docker Setup

### Prerequisites
- Docker Desktop
- Docker Compose
- Project environment configuration

### Build and start

```bash
docker compose up -d --build
```

### Check container status

```bash
docker compose ps
```

### View application logs

```bash
docker compose logs -f
```

### Stop the application

```bash
docker compose down
```

Application URL: http://localhost:8000

## 4. Docker Verification

The application was successfully started using Docker.

| Verification | Result |
|---|---|
| Docker image creation | Successful |
| Container startup | Successful |
| Container health | Healthy |
| Application port | 8000 |
| OFF mode | Tested successfully |
| Copilot taught questions | 201 records |

## 5. Docker Resource Measurements

Observed using `docker stats --no-stream franchiseops-ai`.

| Metric | Measured value |
|---|---:|
| CPU usage | 0.28% |
| Memory usage | 1.647 GiB |
| Memory limit | 7.583 GiB |
| Memory percentage | 21.72% |
| Process count | 61 |

These are observed values from one local test session.

## 6. Execution Modes

- **OFF mode:** Tested successfully.
- **LITE mode:** Not tested locally.
- **FULL mode:** Not tested locally.

The available laptop does not have an NVIDIA GPU and has approximately 7 GB RAM. The other modes were not claimed as tested.

## 7. AI Copilot – Taught Questions

- CSV source: `taught_questions.csv`
- Original taught questions restored: 200
- Additional question taught: 1
- Current displayed count: 201 / 200
- Still open: 0

A refrigerator temperature logging question was added and successfully verified through Copilot. The response displayed its source as a taught answer.

## 8. Database Backup

Before restoring the taught questions, a SQLite database backup was created.

Active database:

`/app_data/franchise_database.db`

## 9. Screenshots

The `screenshots/` folder contains the available Docker and application evidence:

- `docker_status.png` – Container health and status.
- `docker_resources.png` – CPU and memory usage.
- `docker_images.png` – Docker images.
- `application.png` – Application running locally.
- `off_mode.png` – OFF-mode application evidence.
- `taught_questions.png` – Teach Copilot progress.

## 10. Limitations

FULL and LITE modes were not tested on the available laptop. Their execution results and performance measurements are therefore not reported.

