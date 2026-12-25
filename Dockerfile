FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates wget \
 && wget -q https://github.com/binwiederhier/ntfy/releases/download/v2.39.0/ntfy_2.39.0_linux_amd64.tar.gz -O /tmp/n.tgz \
 && mkdir -p /app && tar -xzf /tmp/n.tgz -C /app --strip-components=1 && rm /tmp/n.tgz \
 && apt-get purge -y wget && apt-get autoremove -y && rm -rf /var/lib/apt/lists/*
WORKDIR /app
ENV NTFY_BASE_URL=https://fuxiu-push.hostless.app NTFY_CACHE_FILE=/tmp/cache.db NTFY_AUTH_FILE=/tmp/auth.db NTFY_UPSTREAM_BASE_URL=https://ntfy.sh
CMD ["sh","-c","NTFY_LISTEN_HTTP=:${PORT:-8000} exec ./ntfy serve"]
