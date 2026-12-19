#!/bin/bash

URL="https://api.render.com/v1/services/$1/deploys/$2"
AUTH_HEADER="Authorization: Bearer $3"

for i in {1..59} ; do
    if curl -H "$AUTH_HEADER" "$URL" | grep -q "live"
    then
        echo "Deployment is done"
        exit 0
    fi
    echo "Waiting for deployment to finish..."
    sleep 1
done
if curl -H "$AUTH_HEADER" "$URL" | grep -q "live"
then
  echo "Deployment is done"
  exit 0
fi
echo "Deployment did not finish"
exit 1