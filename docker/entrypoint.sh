#!/bin/bash

# 将 GZCTF_FLAG 环境变量的值写入 /flag/flag 文件
echo "$GZCTF_FLAG" > ./flag/flag

# 启动 Flask 应用
flask run --host=0.0.0.0 --port=80