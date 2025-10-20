#!/usr/bin/env bash

source .env

curl \
    --silent \
    -X POST \
    -H "Content-Type: application/json" \
    -d @getUpdatesRequest.json \
    $TG_URL/getUpdates | jq