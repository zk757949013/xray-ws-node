FROM alpine:3.24.4
RUN apk add --no-cache ca-certificates unzip curl && curl -sSL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip && unzip /tmp/x.zip -d /usr/local/bin xray geoip.dat geosite.dat && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
