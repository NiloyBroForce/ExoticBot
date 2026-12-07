FROM ghcr.io/openclaw/openclaw:latest
ENV OPENCLAW_GATEWAY_PORT=10000
EXPOSE 10000
CMD ["openclaw", "gateway", "run", "--port", "10000"]
