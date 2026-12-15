#!/bin/bash

argc=$#
expected_args=6
if [ $argc -ne $expected_args ]; then
    >&2 echo "usage: make-backup.sh <postgres/maria> <container prefix> <user> <database> <output file> <password>"
    return -1
fi

container=`docker ps -q -f status=running -f name="$2"`

if [ "$1" = "postgres" ]; then
    docker exec \
        -e PGPASSWORD=$6 \
        $container \
        /usr/bin/env bash -c "pg_dump --no-password --clean --if-exists --username $3 --format plain $4" \
        > $5
else
    docker exec \
        -e MYSQL_PWD=$6 \
        $container \
        /usr/bin/env bash -c "mariadb-dump --add-drop-database --user $3 --databases $4" \
        > $5
fi
