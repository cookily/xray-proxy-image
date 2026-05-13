FROM alpine:3.19

LABEL maintainer="hermes"
LABEL version="26.5.9"
LABEL xray.version="26.5.9"

# 安装依赖
RUN apk add --no-cache \
    ca-certificates \
    curl \
    tzdata \
    unzip

# 下载 xray 26.5.9
RUN curl -L https://github.com/XTLS/Xray-core/releases/download/v26.5.9/Xray-linux-64.zip -o /tmp/xray.zip \
    && unzip /tmp/xray.zip xray geoip.dat geosite.dat -o /tmp \
    && mv /tmp/xray /usr/local/bin/xray \
    && mv /tmp/geoip.dat /usr/local/bin/geoip.dat \
    && mv /tmp/geosite.dat /usr/local/bin/geosite.dat \
    && rm /tmp/xray.zip \
    && chmod +x /usr/local/bin/xray

# 端口
EXPOSE 10808/tcp 10809/tcp

# 卷（配置文件挂载点）
VOLUME ["/etc/xray"]

# 复制入口脚本
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
