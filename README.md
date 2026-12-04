# Expandly Dev Environment

Shared development environment for the Expandly ERP graduation project
(Frappe + ERPNext + the `graduation_erp` app), running in a VS Code Dev Container.

## Pinned versions

| Tool | Version |
|---|---|
| Frappe | v16.62.2 |
| ERPNext | v16.62.0 |
| graduation_erp | `staging` branch of Expandly_Erp_System |
| Python | 3.14 |
| Node | v24 |
| MariaDB | 11.8 |
| Redis | alpine |

Docker images are pinned by digest in `.devcontainer/docker-compose.yml`.
Config was copied from frappe_docker at commit `6876402a61a9dc100ce57a1dfaa187817e819a08`.

## Requirements

- Docker Desktop (WSL2 backend on Windows) with WSL integration enabled
- VS Code + the Dev Containers extension
- Git

## First-time setup

1. Clone this repo (inside WSL on Windows, not under C:\):
   git clone https://github.com/MohamedxFawzi/expandly-dev-env.git
   cd expandly-dev-env
2. Open it in VS Code: `code .`
3. Run "Dev Containers: Reopen in Container" and wait for the build.
4. In the container terminal (prompt `frappe@...:/workspace/development$`):
   bash setup.sh
   This takes 10-20 minutes.
5. Start the server:
   cd frappe-bench && bench start
6. Open http://development.localhost:8000  (Administrator / admin)

`setup.sh` refuses to run if `frappe-bench` already exists.
To start over, delete `development/frappe-bench` and run it again.

## Working on the app

- The app code lives in `development/frappe-bench/apps/graduation_erp`
  (repo: Expandly_Erp_System).
- Create a feature branch from `staging`, push it, and open a Pull Request into `staging`.
  Do not push directly to `staging`.
- Never commit this environment's `frappe-bench` folder (it is git-ignored).

## Changing versions

Only change `apps.json`, `setup.sh` or `docker-compose.yml` through a Pull Request
agreed with the whole team, then everyone recreates their bench.
