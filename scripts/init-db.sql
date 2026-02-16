-- Create user and database (run inside Postgres container if not using POSTGRES_* env)
-- With docker-compose.yml using POSTGRES_DB=odoo-min, POSTGRES_USER=odoo, this is done automatically.
-- To run manually inside container:
--   docker exec -it odoo-db psql -U postgres -f /path/init-db.sql

CREATE USER odoo WITH PASSWORD 'odoo';
CREATE DATABASE "odoo-min" OWNER odoo;
GRANT ALL PRIVILEGES ON DATABASE "odoo-min" TO odoo;
\c "odoo-min"
GRANT ALL ON SCHEMA public TO odoo;
