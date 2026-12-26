#!/bin/sh
set -u
T=$(gcloud auth print-access-token)
W=$(curl --silent --show-error --max-time 20 --request POST --header "Authorization: Bearer $T" --header "Content-Type: text/plain" --data-binary "BB_CB_WRITE_CONTROL" --output /tmp/write-response --write-out "%{http_code}" "https://storage.googleapis.com/upload/storage/v1/b/project-3714f79b-96d5-4214-84f_cloudbuild/o?uploadType=media&name=bb-cb-check-rerun-1226%2Fwrite-control.txt")
printf "WRITE_CODE=%s\n" "$W"
cat /tmp/write-response
D=$(curl --silent --show-error --max-time 20 --request DELETE --header "Authorization: Bearer $T" --output /tmp/delete-response --write-out "%{http_code}" "https://storage.googleapis.com/storage/v1/b/project-3714f79b-96d5-4214-84f_cloudbuild/o/bb-cb-check-rerun-1226%2Fdelete-control.txt")
printf "DELETE_CODE=%s\n" "$D"
cat /tmp/delete-response
