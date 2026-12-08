# 약서랍 MCP 서버(Streamable HTTP, /mcp). server.mjs는 src/ 의 TypeScript를 esbuild로 묶은 단일 파일이다.
FROM node:22-slim
WORKDIR /app
COPY server.mjs .
ENV NODE_ENV=production \
    PHARMACY_HOURS=off \
    LISTEN_PORT=8000
EXPOSE 8000
USER node
CMD ["node", "server.mjs"]
