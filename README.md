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

## Notes and troubleshooting

- **Use one method only:** open the project with VS Code > "Reopen in Container".
  Do not also start the containers manually with `docker compose`. Each method creates a
  separate MariaDB volume, and mixing them gives `Access denied for user ... (1045)`.
- **Recommended way to run the setup** (keeps VS Code responsive and survives a closed window):
  ```
  cd /workspace/development
  setsid nohup bash setup.sh > setup.log 2>&1 < /dev/null &
  tail -n 5 setup.log
  ```
  It is finished when the log ends with `Done. Start the server with: ...`.
  Keep the `frappe-bench` folder collapsed in the VS Code Explorer while it runs.
  If VS Code says "The window is not responding", choose **Keep Waiting**.
- **If the setup fails** (for example a network timeout): run `rm -rf frappe-bench` and start it again.
  The script refuses to reuse a half-built bench.
- **First login wizard:** use the same values on every machine so screenshots match:
  Company Name `Test Company`, Abbreviation `TC`, Chart of Accounts `Standard`.
  Login: `Administrator` / `admin`.
