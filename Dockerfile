
ARG N8N_VERSION=3.5.8
FROM n8nio/n8n:${N8N_VERSION}

ENV N8N_CUSTOM_EXTENSIONS=/opt/n8n-custom

ENV NODE_PATH=/usr/local/lib/node_modules/n8n/node_modules:/usr/local/lib/node_modules

ENV N8N_TRUST_PROXY=true
ENV N8N_ENCRYPTION_KEY="c7BeP9{Yq^5%q[8,A1)]]d!I9P0qfLy*"

COPY --chown=node:node .n8n/custom /opt/n8n-custom

USER node
EXPOSE 5678
