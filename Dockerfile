FROM cloudflare/cloudflared:latest AS cf
FROM alpine:latest
RUN apk add --no-cache autossh openssh-client
COPY --from=cf /usr/local/bin/cloudflared /usr/local/bin/cloudflared
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
