FROM docker.io/library/alpine:latest

ARG NGINX_UI_VERSION=2.3.11

RUN apk add --no-cache ca-certificates curl tzdata wget tar

# 设置工作目录与环境变量
WORKDIR /app

# 下载官方的 nginx-ui-linux-64.tar.gz 预编译包
RUN wget https://github.com/0xJacky/nginx-ui/releases/download/v${NGINX_UI_VERSION}/nginx-ui-linux-64.tar.gz && \
    tar -xzf nginx-ui-linux-64.tar.gz -C /app && \
    rm -f nginx-ui-linux-64.tar.gz

# 赋予二进制文件执行权限，并将其软链接到系统路径以便全局调用
RUN chmod +x /app/nginx-ui

EXPOSE 9000

ENTRYPOINT ["/app/nginx-ui", "-config", "/etc/nginx-ui/app.ini"]