#!/usr/bin/env bash

source .env

curl \
    --silent \
    -X POST \
    -H "Content-Type: application/json" \
    -d @sendMessageRequest.json \
    $TG_URL/sendMessage | jq