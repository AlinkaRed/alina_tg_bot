#!/usr/bin/env bash

source .env
curl --silent $TG_URL/getMe | jq
