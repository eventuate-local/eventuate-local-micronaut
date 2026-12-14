#! /bin/bash

set -e

export database=postgres
export MICRONAUT_ENVIRONMENTS=postgres
export EVENTUATEDATABASE=postgresql

./scripts/_build-and-test-all.sh postgres "$@"