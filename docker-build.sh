#!/bin/bash

ctf_name=web-python_ssti

registry_url=harbor.elsworld.cn:8443
image_name=${registry_url}/ctf/${ctf_name}
image_version=1.0

docker_name=ctf-${ctf_name}
docker_port=30000

# 停止并删除现有容器（如果存在）
docker stop $docker_name 2>/dev/null || true
docker rm $docker_name 2>/dev/null || true

# 删除旧镜像（如果存在）
docker rmi $image_name:$image_version 2>/dev/null || true

# 构建镜像
docker build -t $image_name:$image_version -f ./docker/Dockerfile .

# 运行新容器
docker run -d \
    -p $docker_port:80 \
    -e "GZCTF_FLAG=flag{test_flag}" \
    --name $docker_name \
    --restart always \
    $image_name:$image_version

echo "容器已启动，正在查看日志..."
# 显示容器日志
docker logs -f $docker_name