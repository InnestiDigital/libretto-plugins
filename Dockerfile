FROM node:22-alpine

LABEL io.modelcontextprotocol.server.name="io.github.InnestiDigital/libretto"

WORKDIR /app

COPY --chown=node:node plugins/libretto/server/libretto-files.mjs /app/libretto-files.mjs

USER node

# Local stdio MCP server for media, font, and design-system file uploads.
# Starts without credentials so registries and inspectors can call initialize and tools/list;
# tool invocations return setup instructions until LIBRETTO_MCP_TOKEN is configured.
ENTRYPOINT ["node", "/app/libretto-files.mjs"]
