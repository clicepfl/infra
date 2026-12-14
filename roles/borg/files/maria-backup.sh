#!/bin/bash

argc=$#
expected_args=3
if [ $argc -ne $expected_args ]; then
    >&2 echo "usage: maria-backup.sh <user> <database> <output file>"
    return -1
fi

mariadb-dump --add-drop-database --user $1 --databases $2 --result-file $3

