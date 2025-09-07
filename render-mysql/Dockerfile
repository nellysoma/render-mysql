# Use the official MySQL 8.0 image
FROM mysql:8.0

# Copy initialization scripts into the container
COPY initdb/ /docker-entrypoint-initdb.d/

# Expose MySQL port
EXPOSE 3306
