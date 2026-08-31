# pdf.js 查看器 + nginx（含页面间距切换功能）
FROM nginx:alpine

# 拷贝 pdf.js 构建产物（viewer 在 /web/ 子目录，核心库在 /build/）
COPY build/generic/ /usr/share/nginx/html/

# 自定义 nginx 配置（/web/ 路径 + /openlist/ 反向代理 + MIME）
COPY deploy/default.conf /etc/nginx/conf.d/default.conf

# 容器内部监听 80 端口
EXPOSE 80
