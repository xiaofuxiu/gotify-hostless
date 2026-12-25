FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates wget unzip \
 && wget -q https://github.com/gotify/server/releases/download/v3.2.0/gotify-linux-amd64.zip -O /tmp/g.zip \
 && mkdir -p /app && unzip -q /tmp/g.zip -d /app && rm /tmp/g.zip && chmod +x /app/gotify-linux-amd64 \
 && apt-get purge -y wget unzip && apt-get autoremove -y && rm -rf /var/lib/apt/lists/*
WORKDIR /app
ENV GOTIFY_SERVER_PORT=8000 GOTIFY_DATABASE_DIALECT=sqlite3 GOTIFY_DATABASE_CONNECTION=data/gotify.db GOTIFY_DEFAULTUSER_NAME=admin
RUN mkdir -p /app/data
CMD ["sh","-c","GOTIFY_SERVER_PORT=${PORT:-8000} exec ./gotify-linux-amd64"]
