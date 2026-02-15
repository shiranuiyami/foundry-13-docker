#!/bin/bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "$GREEN=== FoundryVTT Container Startup ===$NC"

FOUNDRY_HOSTNAME=${FOUNDRY_HOSTNAME:-localhost}
FOUNDRY_ROUTE_PREFIX=${FOUNDRY_ROUTE_PREFIX:-}
FOUNDRY_PROXY_SSL=${FOUNDRY_PROXY_SSL:-false}
FOUNDRY_PROXY_PORT=${FOUNDRY_PROXY_PORT:-80}
FOUNDRY_PORT=${FOUNDRY_PORT:-30000}
FOUNDRY_DATAPATH=${FOUNDRY_DATAPATH:-/data}
FOUNDRY_IP_DISCOVERY=${FOUNDRY_IP_DISCOVERY:-true}
FOUNDRY_LOCAL_HOSTNAME=${FOUNDRY_LOCAL_HOSTNAME:-}

echo -e "${YELLOW}CREATE Config dir...${NC}"
mkdir -p $FOUNDRY_DATAPATH/Config

CONFIG_FILE="$FOUNDRY_DATAPATH/Config/options.json"

if [ ! -f "${CONFIG_FILE}" ]; then
    echo -e "${YELLOW}Config file not found: ${CONFIG_FILE}${NC}"
    echo -e "${GREEN}Generate config file...${NC}"

    cat > "${CONFIG_FILE}" <<EOF
{
    "port": ${FOUNDRY_PORT},
    "upnp": false,
    "hostname": "${FOUNDRY_HOSTNAME}",
    "routePrefix": "${FOUNDRY_ROUTE_PREFIX}",
    "sslCert": null,
    "sslKey": null,
    "dataPath": "${FOUNDRY_DATAPATH}",
    "proxySSL": "${FOUNDRY_PROXY_SSL}",
    "proxyPort": "${FOUNDRY_PROXY_PORT}",
    "ipDiscovery": "${FOUNDRY_IP_DISCOVERY}",
    "localHostname": "${FOUNDRY_LOCAL_HOSTNAME}",
    "updateChannel": "stable"
}
EOF

    echo -e "${GREEN}Config generated!${NC}"
else
    echo -e "${GREEN}Config found: ${CONFIG_FILE}${NC}"
fi

echo -e "${GREEN}=== Configuration FoundryVTT ===${NC}"
echo -e "Version: ${FOUNDRY_VERSION}"
echo -e "Hostname: ${FOUNDRY_HOSTNAME}"
echo -e "Port: ${FOUNDRY_PORT}"
echo -e "Route Prefix: ${FOUNDRY_ROUTE_PREFIX:-<none>}"
echo -e "Proxy SSL: ${FOUNDRY_PROXY_SSL}"
echo -e "Proxy Port: ${FOUNDRY_PROXY_PORT}"
echo -e "IP Discovery: ${FOUNDRY_IP_DISCOVERY}"
echo -e "Local Hostname: ${FOUNDRY_LOCAL_HOSTNAME:-<none>}"
echo -e "Dev Mode: ${FOUNDRY_DEV_MODE}"
echo -e "${GREEN}===============================${NC}"

echo -e "${GREEN}Start FoundryVTT...${NC}"
exec node /foundry/main.js \
    --dataPath="$FOUNDRY_DATAPATH" \
    "$@"
