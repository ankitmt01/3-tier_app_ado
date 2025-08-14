FROM postgres:15-alpine
LABEL maintainer="yourname@example.com"

# Set environment variables for PostgreSQL
# These can be overridden at runtime by Kubernetes secrets or configmaps
ENV POSTGRES_USER=admin
ENV POSTGRES_PASSWORD=secretpassword
ENV POSTGRES_DB=appdb

# Copy initialization scripts (optional)
# Scripts in /docker-entrypoint-initdb.d are run if an empty DB is initialized
COPY init.sql /docker-entrypoint-initdb.d/init.sql

EXPOSE 5432

# Default command is already handled by the base postgres image
