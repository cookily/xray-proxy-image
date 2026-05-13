#!/bin/sh
set -e

CONFIG_FILE="/etc/xray/config.json"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "错误：配置文件不存在，请挂载 config.json 到 /etc/xray/config.json"
    echo "示例：docker run -v /path/to/config.json:/etc/xray/config.json ..."
    exit 1
fi

echo "Xray 26.5.9 启动中..."
exec xray run -c "$CONFIG_FILE"
