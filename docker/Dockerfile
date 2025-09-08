# 使用官方 Python 运行时作为基础镜像
FROM python:3.9-slim

# 设置工作目录
WORKDIR /app

# 复制 requirements.txt 文件（如果存在）
COPY requirements.txt .

# 安装 Flask（如果 requirements.txt 不存在，则直接安装）
RUN pip install -r requirements.txt || pip install flask

# 复制应用代码到容器中
COPY app.py .

# 复制 flag
COPY /flag ./flag

# 复制 entrypoint.sh 脚本
COPY docker/entrypoint.sh /entrypoint.sh

# 设置 entrypoint.sh 可执行权限
RUN chmod +x /entrypoint.sh

# 暴露应用运行的端口
EXPOSE 80

# 设置环境变量
ENV FLASK_APP=app.py

# 使用自定义入口点脚本
ENTRYPOINT ["/entrypoint.sh"]