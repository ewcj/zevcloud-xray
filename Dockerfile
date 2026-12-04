FROM alpine:3.20 AS dl
ARG XRAY_VERSION=v25.8.3
RUN apk add --no-cache curl unzip && \
    curl -fsSL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip" && \
    unzip -o /tmp/xray.zip -d /xray && chmod +x /xray/xray

FROM alpine:3.20
RUN apk add --no-cache ca-certificates
COPY --from=dl /xray/xray /usr/local/bin/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENV PORT=8000
EXPOSE 8000
CMD ["/entrypoint.sh"]
