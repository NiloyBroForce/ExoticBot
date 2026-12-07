FROM ghcr.io/openclaw/openclaw:latest
ENV OPENCLAW_GATEWAY_PORT=10000
RUN openclaw config set gateway.mode local && \
    openclaw config set gateway.bind lan && \
    openclaw config set tools.profile minimal
EXPOSE 10000
CMD ["openclaw", "gateway", "run", "--port", "10000", "--bind", "lan", "--allow-unconfigured"]
