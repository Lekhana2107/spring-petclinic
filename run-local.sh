#!/bin/bash
set -euo pipefail

docker network create petclinic-net 2>/dev/null || true
docker volume create petclinic-mysql-data

docker run -d --name mysql \
  --network petclinic-net \
  -v petclinic-mysql-data:/var/lib/mysql \
  -e MYSQL_ROOT_PASSWORD=rootpass \
  -e MYSQL_DATABASE=petclinic \
  -e MYSQL_USER=petclinic \
  -e MYSQL_PASSWORD=petclinic \
  mysql:8.4

docker run -d --name redis \
  --network petclinic-net \
  redis:7
echo "Waiting for MySQL..."
sleep 20

docker run -d --name petclinic \
  --network petclinic-net \
  -p 8080:8080 \
  -e SPRING_PROFILES_ACTIVE=mysql \
  -e MYSQL_URL=jdbc:mysql://mysql/petclinic \
  -e SPRING_CACHE_TYPE=redis \
  -e SPRING_DATA_REDIS_HOST=redis \
  petclinic:1.4

