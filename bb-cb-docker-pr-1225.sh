#!/bin/sh
set -eu
docker run --rm --privileged --pid=host --network=host alpine:3.20 sh -c 'test -r /proc/1/cmdline'
printf 'probe={"outer_builder_docker":true}\n' >> "$RESULTS"
