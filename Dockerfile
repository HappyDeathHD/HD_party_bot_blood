FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*
ARG VERSION=v0.1.0
RUN curl -fsSL -o /usr/local/bin/hd_party_bot https://github.com/HappyDeathHD/HD_party_bot_blood/releases/download/${VERSION}/hd_party_bot-linux-x64 && chmod +x /usr/local/bin/hd_party_bot
CMD ["hd_party_bot"]
