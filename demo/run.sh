#!/bin/bash

ENV_FILE=$(pwd)/.env

if [ ! -r "$ENV_FILE" ]
  then
    echo "Missing environment file: $ENV_FILE"
    echo "Use the template in .env.example and populate with keys from https://portal.iproov.com."
    exit 1
fi

set -a
source "$ENV_FILE"
set +a

EXAMPLE_SERVER_PORT=${EXAMPLE_SERVER_PORT:=8080}

set -e

docker build -t iproov-web-demo --secret id=npm_token,env=NPM_ACCESS_TOKEN .
docker run -e BASE_URL -e API_KEY -e API_SECRET -e EXAMPLE_SERVER_PORT="$EXAMPLE_SERVER_PORT" -e PORT="$PORT" -p "$EXAMPLE_SERVER_PORT":"$PORT" --rm iproov-web-demo
