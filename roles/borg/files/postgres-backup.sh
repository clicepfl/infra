#!/bin/bash

argc=$#
expected_args=3
if [ $argc -ne $expected_args ]; then
    >&2 echo "usage: postgres-backup.sh <user> <database> <output file>"
    return -1
fi

pg_dump --no-password --clean --if-exists --username $1 --format plain $2 -f $3

