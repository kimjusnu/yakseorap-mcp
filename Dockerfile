# 약서랍 MCP 서버(Streamable HTTP, /mcp). server.mjs는 src/ 의 TypeScript를 esbuild로 묶은 단일 파일이라
# 실행에는 node 바이너리만 있으면 된다. 취약점 검사(12-08 반려: zlib1g CVE-2023-45853, npm 안의 cross-spawn)를
# 피하려고 알파인 패키지를 최신으로 올리고, 쓰지 않는 npm·yarn·corepack을 지운다.
FROM node:22-alpine
RUN apk upgrade --no-cache \
 && rm -rf /usr/local/lib/node_modules /usr/local/bin/npm /usr/local/bin/npx \
           /usr/local/bin/corepack /usr/local/bin/yarn /usr/local/bin/yarnpkg /opt/yarn-*
WORKDIR /app
COPY server.mjs .
ENV NODE_ENV=production \
    PHARMACY_HOURS=off \
    LISTEN_PORT=8000
EXPOSE 8000
USER node
CMD ["node", "server.mjs"]
