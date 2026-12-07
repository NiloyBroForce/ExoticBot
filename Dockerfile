FROM ghcr.io/openclaw/openclaw:latest
ENV OPENCLAW_GATEWAY_PORT=10000
ENV NODE_OPTIONS="--max-old-space-size=320"
RUN openclaw config set gateway.mode local && \
    openclaw config set gateway.bind lan && \
    openclaw config set tools.profile minimal
EXPOSE 10000
CMD ["sh", "-c", "openclaw gateway run --port ${PORT:-10000} --bind lan --allow-unconfigured"]
