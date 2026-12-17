#!/usr/bin/env bash

[[ $# -ne 1 ]] && { echo "conly one argument hould be provided 'start' of 'stop'"; exit 1; }

if [[ "$1" == 'start' ]]; then
	docker network create wp-net
	docker run --rm -d --name db --network wp-net \
		-e MARIADB_ROOT_PASSWORD=pass \
		-e MARIADB_DATABASE=wp \
		mariadb:latest
	sleep 20
	docker run --rm -d --name wp --network wp-net \
		-e WORDPRESS_DB_HOST=db \
		-e WORDPRESS_DB_USER=root \
		-e WORDPRESS_DB_PASSWORD=pass \
		-e WORDPRESS_DB_NAME=wp \
		-e WORDPRESS_TABLE_PREFIX=wp_ \
		wordpress:latest
	docker run --rm -d --name rp --network wp-net \
	-p 80:80 \
	-v $(pwd)/Caddyfile:/etc/caddy/Caddyfile \
	caddy:alpine

elif [[ "$1" == 'stop' ]]; then
	docker container stop -t 0 wp
	docker container stop -t 0 db
	docker container stop -t 0 rp
	docker network rm wp-net
else
	echo 'argument is not recognised'
	exit 1
fi
