# xray-proxy-image

> 基于 alpine:3.19 的 xray Docker 镜像，内含 xray 26.5.9。

---

## 源码来源

xray 二进制来自 [XTLS/Xray-core](https://github.com/XTLS/Xray-core)，采用 MIT 许可证。

**上游项目：**
- [XTLS/Xray-core](https://github.com/XTLS/Xray-core) - xray 核心（MIT 许可证）

---

## 镜像信息

- 基础镜像：`alpine:3.19`
- xray 版本：26.5.9
- 镜像大小：~50MB

## 快速使用

**镜像已发布到 Docker Hub**，可直接拉取使用：

```bash
docker pull yourname/xray-proxy:26.5.9
```

配合部署配置使用：

```bash
# 克隆部署配置仓库
git clone https://github.com/yourname/xray-proxy-compose.git
cd xray-proxy-compose

# 填入节点信息
cp config.json.example config.json
vim config.json

# 启动
docker compose up -d
```

## 相关项目

| 项目 | 说明 |
|------|------|
| [xray-proxy-compose](https://github.com/yourname/xray-proxy-compose) | 一键部署配置（推荐） |
| Docker Hub: `yourname/xray-proxy:26.5.9` | 镜像地址 |

## 手动运行

```bash
docker run -d \
  --name xray-proxy \
  --restart unless-stopped \
  -p 10808:10808 \
  -p 10809:10809 \
  -v /path/to/config.json:/etc/xray/config.json:ro \
  yourname/xray-proxy:26.5.9
```

## 端口

| 端口 | 协议 | 说明 |
|------|------|------|
| 10808 | HTTP | HTTP 代理 |
| 10809 | SOCKS5 | SOCKS5 代理 |

## 数据文件

镜像内置：
- `geoip.dat` - IP 地理数据库
- `geosite.dat` - 域名分类数据库

---

## 免责声明

1. **用途限制**：本项目仅供学习技术交流使用，请勿用于任何违法违规用途。在某些地区或场景下使用本项目可能违反当地法律法规，使用者需自行确认并承担全部责任。

2. **节点责任**：本项目不提供任何代理节点，所有节点配置需由用户自行准备。

3. **无担保**：使用本项目即表示同意自行承担全部风险，作者不对任何直接或间接损失负责，包括但不限于数据丢失、业务中断等。

4. **商标声明**：xray 和 XTLS 是 [XTLS/Xray-core](https://github.com/XTLS/Xray-core) 的注册商标，本项目与此项目无关联。

5. **许可证**：xray-core 采用 [MIT 许可证](https://github.com/XTLS/Xray-core/blob/main/LICENSE)。

---

*文档生成时间：2026-05-13*
