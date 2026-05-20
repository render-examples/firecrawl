#!/bin/sh
# Build NUQ_RABBITMQ_URL and PLAYWRIGHT_MICROSERVICE_URL from the hostport
# pairs the Blueprint provides via fromService. Both upstream env vars expect
# fully-qualified URLs with scheme prefixes, which render.yaml can't construct
# directly.
set -eu

if [ -n "${NUQ_RABBITMQ_HOSTPORT:-}" ] && [ -z "${NUQ_RABBITMQ_URL:-}" ]; then
  export NUQ_RABBITMQ_URL="amqp://${NUQ_RABBITMQ_HOSTPORT}"
  echo "entrypoint: NUQ_RABBITMQ_URL=${NUQ_RABBITMQ_URL}"
fi

if [ -n "${PLAYWRIGHT_HOSTPORT:-}" ] && [ -z "${PLAYWRIGHT_MICROSERVICE_URL:-}" ]; then
  export PLAYWRIGHT_MICROSERVICE_URL="http://${PLAYWRIGHT_HOSTPORT}/scrape"
  echo "entrypoint: PLAYWRIGHT_MICROSERVICE_URL=${PLAYWRIGHT_MICROSERVICE_URL}"
fi

exec "$@"
