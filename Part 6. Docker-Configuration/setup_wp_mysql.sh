#!/bin/bash

# Pull WP and MySQL Imgs
docker pull mysql:latest
docker pull wordpress:latest

# Run MySQL container
docker run -d \
  --name wordpressdb \
  -e MYSQL_DATABASE=wordpress \
  -e MYSQL_USER=wpuser \
  -e MYSQL_PASSWORD=wppassword \
  -e MYSQL_ROOT_PASSWORD=rootpassword \
  mysql:latest

# Run WP container
docker run -d \
  --name wordpress \
  -e WORDPRESS_DB_HOST=wordpressdb:3306 \
  -e WORDPRESS_DB_USER=wpuser \
  -e WORDPRESS_DB_PASSWORD=wppassword \
  -e WORDPRESS_DB_NAME=wordpress \
  -p 80:80 \
  --link wordpressdb:mysql \
  wordpress:latest
