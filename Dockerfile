FROM alpine:latest
RUN apk add --no-cache autossh openssh-client curl && \
    curl -L https://github.com -o /usr/local/bin/cloudflared && \
    chmod +x /usr/local/bin/cloudflared
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
