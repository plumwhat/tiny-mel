FROM node:22-alpine

WORKDIR /app

# Copy only runtime files needed by Tiny MEL (zero npm runtime dependencies)
COPY package.json server.mjs LICENSE NOTICE README.md ./
COPY src ./src
COPY public ./public

RUN mkdir -p /app/data

ENV NODE_ENV=production \
    PORT=8787 \
    TZ=Australia/Melbourne \
    NODE_OPTIONS="--dns-result-order=ipv4first --no-network-family-autoselection"

EXPOSE 8787
VOLUME ["/app/data"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8787/api/health >/dev/null 2>&1 || exit 1

CMD ["node", "/app/server.mjs"]
