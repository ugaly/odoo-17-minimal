# Odoo Mini App

## Database: odoo-min (user: odoo, password: odoo)

With this `docker-compose.yml`, the **Postgres container** creates the database and user automatically:

- **Database:** `odoo-min`
- **User:** `odoo`
- **Password:** `odoo`
- **Owner:** `odoo` (owner of database `odoo-min`)

No extra terminal steps are required for the DB when using Docker.

---

## If you want to create user/DB manually (e.g. local Postgres or inside container)

**Option A – Using Docker (after `docker compose up -d`):**

```bash
# Create user
docker exec -it odoo-db psql -U postgres -c "CREATE USER odoo WITH PASSWORD 'odoo';"

# Create database and set owner
docker exec -it odoo-db psql -U postgres -c "CREATE DATABASE \"odoo-min\" OWNER odoo;"

# Grant all privileges
docker exec -it odoo-db psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE \"odoo-min\" TO odoo;"
docker exec -it odoo-db psql -U postgres -d odoo-min -c "GRANT ALL ON SCHEMA public TO odoo;"
```

**Option B – Local PostgreSQL (e.g. Homebrew on macOS):**

```bash
createuser -U postgres -P odoo   # enter password: odoo
createdb -U postgres -O odoo odoo-min
psql -U postgres -d odoo-min -c "GRANT ALL ON SCHEMA public TO odoo;"
```

---

## Run the stack

```bash
docker compose up -d
```

Then open: **http://localhost:8069**

### Database init (automatic)

The stack includes an **odoo-init** service that initializes the database `odoo-min` with the base module before the main Odoo app starts. On first `docker compose up`, init runs once (~1–2 minutes); then Odoo is ready. On later runs, init exits quickly.

If you still see "Database odoo-min not initialized" or 500 errors, bring the stack down and up again so init runs:

```bash
docker compose down
docker compose up -d
```

Wait until `odoo-init` has finished (check with `docker compose ps`; it should show "Exit 0"). Then open **http://localhost:8069**, choose database **odoo-min**, and complete the setup wizard (master password, admin user, etc.).

If init failed partway in the past, reset the DB and start clean:

```bash
docker compose down
docker compose up -d db
# Wait a few seconds for Postgres, then:
docker exec -it odoo-db psql -U odoo -d template1 -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'odoo-min' AND pid <> pg_backend_pid();"
docker exec -it odoo-db psql -U odoo -d template1 -c "DROP DATABASE \"odoo-min\";"
docker exec -it odoo-db psql -U odoo -d template1 -c "CREATE DATABASE \"odoo-min\" OWNER odoo;"
docker compose up -d
```

---

## Custom addons (Mini Shop)

- Addons live in `./addons` (mounted as `/mnt/extra-addons`).
- After adding or changing a module:
  ```bash
  docker compose restart
  ```
- In Odoo: **Apps** → **Update Apps List** → search **Mini Shop** → **Install**.

---

## Developer mode

- In Odoo: Settings → Activate **Developer Mode**.
- To run Odoo with `--dev=all`, add to the `odoo` service in `docker-compose.yml`:
  ```yaml
  command: odoo --dev=all
  ```
