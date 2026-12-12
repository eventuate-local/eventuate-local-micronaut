#! /bin/bash

set -e

export EVENTUATE_EVENT_TRACKER_ITERATIONS=160


./gradlew "$@" testClasses

./gradlew "${database?}ComposeDown"
./gradlew "${database?}ComposeUp"

./gradlew cleanTest build

./gradlew "${database?}ComposeDown"

export USE_DB_ID=true
export EVENTUATE_OUTBOX_ID=1

./gradlew "${database?}ComposeUp"

./gradlew cleanTest build

./gradlew "${database?}ComposeDown"
