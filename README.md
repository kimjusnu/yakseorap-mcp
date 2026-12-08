# 약서랍 MCP 서버

약 이름만 말하면 식약처 DUR·e약은요 공개 데이터로 병용금기·성분 중복·나이·임신 주의를 점검하는 MCP 서버입니다.

- 엔드포인트: `POST /mcp` (MCP Streamable HTTP, 무상태), 상태 확인 `GET /healthz`
- 컨테이너 포트: 8000
- 환경 변수: `DATA_GO_KR_API_KEY`(공공데이터포털 인증키, 시크릿으로 넣음), `PHARMACY_HOURS`(기본 `off`)
- `server.mjs`는 TypeScript 소스를 esbuild로 묶은 단일 파일입니다.
