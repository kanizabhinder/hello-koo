# Hello-Cloud on KooLabs with Docker

This project containerizes a simple Flask web app and runs it locally and on Huawei KooLabs VM.

## Endpoints
- `/` → Hello from KooLabs!
- `/healthz` → {"status": "ok"}

## How to run locally
```
make build
make run
make test
```

## Architecture (KooLabs VM)
[Browser] → [Public IP:8080] → [Docker Container:5000 → Flask App]

## Deliverables
- Git Repo URL: <Your URL>
- VM Public IP: <Your IP>
- Screenshots: build, run, curl, browser
