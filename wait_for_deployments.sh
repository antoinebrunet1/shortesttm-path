#!/bin/bash

AUTH="Authorization: Bearer $1"
FRONTEND_URL="https://api.render.com/v1/services/$2/deploys?limit=1"
BACKEND_URL="https://api.render.com/v1/services/$3/deploys?limit=1"

for i in {1..59} ; do
    if [ "$(make deployments-are-live auth="$AUTH" frontend_url="$FRONTEND_URL" backend_url="$BACKEND_URL")" ]; then
        echo "Deployments are done"
        exit 0
    fi
    echo "Waiting for deployments to finish..."
    sleep 1
done
if [ "$(make deployments-are-live auth="$AUTH" frontend_url="$FRONTEND_URL" backend_url="$BACKEND_URL")" ]; then
  echo "Deployments are done"
  exit 0
fi
echo "Deployments did not finish"
exit 1