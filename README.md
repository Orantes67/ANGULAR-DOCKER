# Angular Docker Dev 🚀

**Angular Docker Dev** is a small Angular project configured to run entirely inside Docker containers using Docker Compose. The main goal is to avoid installing Node, Angular CLI, or any development dependencies on the host operating system; everything runs inside containers so the host stays clean and less likely to be overloaded.

---

## 🔍 Project overview

This repository contains a simple Angular application and a minimal Docker setup (a `Dockerfile` and `docker-compose.yml`) to run the development server inside a container. The container exposes port `4200` and the compose file maps it to the host so you can access the app at `http://localhost:4200`.

---

## ✅ Benefits

- **No host installation** of Node/Angular/CLI — all tooling runs in containers
- **Reproducible environment** across machines and team members
- **Easy cleanup** — remove containers, networks and volumes without leaving dev artifacts on the host
- **Resource control** — you can limit container CPU/memory to avoid saturating the host OS

> **Tip:** Use Docker resource limits (e.g., `--cpus`, `--memory`) or Docker Desktop settings to keep containers from using too much of the host resources.

---

## ⚙️ Prerequisites

- Docker
- Docker Compose

(Install these on the host; the rest of the tooling runs in containers.)

---

## 🧭 Quick start

Disable Angular CLI analytics (optional):

```bash
docker compose run angular npx ng analytics off
```

Start development server (foreground):

```bash
docker compose up
```

Start in detached mode:

```bash
docker compose up -d
```

Rebuild image from scratch (no cache):

```bash
docker compose build --no-cache
```

Stop and remove containers, networks and volumes (clean slate):

```bash
docker compose down -v --remove-orphans
```

Inspect `angular.json` for build configuration:

```bash
docker compose run angular cat angular.json | grep build
```

---

## 💡 How this helps avoid saturating your host OS

- Running dev tools in containers isolates resource usage: you can allocate specific CPU and memory quotas to each container so they do not monopolize the host.
- Containers keep the host filesystem uncluttered from global node_modules and toolchains, reducing background disk activity.
- Using `docker compose down -v` removes volumes and avoids leftover caches that could consume disk space.

Example of limiting resources when running a container interactively:

```bash
docker compose run --rm --name angular --cpus="1.0" --memory="1g" angular
```

---

## 🛠️ Notes & tips

- The `Dockerfile` in this repo updates npm globally and configures the Angular CLI dev server to listen on `0.0.0.0` so it is reachable from the host.
- If file-change detection is unreliable when using bind mounts, consider enabling polling (CHOKIDAR options) or use a compatible volume configuration.

---

## 📦 Next steps

If you'd like, I can:

- Add this `README.md` to the repository (done),
- Add a short `Makefile` or scripts for common commands,
- Add instructions for creating production builds and a multi-stage Dockerfile.

---

If you want any edits or additional sections (contributing, CI, examples), tell me which changes you'd like. 🔧
