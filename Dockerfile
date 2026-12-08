FROM node:20-alpine
WORKDIR /app
RUN npm install -g @veerswap/mcp-server supergateway
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s CMD wget -qO- http://127.0.0.1:8000/healthz || exit 1
CMD ["sh", "-c", "supergateway --stdio 'veerswap-mcp-server' --port ${PORT:-8000} --baseUrl ${BASE_URL:-http://localhost:8000} --healthEndpoint /healthz --cors"]
