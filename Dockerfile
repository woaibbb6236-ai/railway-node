FROM alpine:latest
RUN apk add --no-cache curl unzip bash python3 && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip /tmp/xray.zip -d /usr/local/bin xray && chmod +x /usr/local/bin/xray
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
