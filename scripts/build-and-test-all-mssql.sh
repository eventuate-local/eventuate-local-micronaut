#! /bin/bash

set -e

export database=mssql
export EVENTUATEDATABASE=mssql

./scripts/_build-and-test-all.sh