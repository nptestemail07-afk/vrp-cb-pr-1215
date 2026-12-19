#!/bin/sh
set -e
printf "BB_NOTIFIER_GCBRUN_1219\n"
if [ -n "${BUILDER_OUTPUT:-}" ]; then printf "BB_NOTIFIER_GCBRUN_1219" > "$BUILDER_OUTPUT/output"; fi

# PR sync after trigger creation
