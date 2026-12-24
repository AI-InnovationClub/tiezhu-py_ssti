# 铁柱的字符串游戏

<img src="assets/site-logo.svg" alt="铁柱的字符串游戏标志" width="112" height="112">

## 题目描述

铁柱最近迷上了 Python 编程，他开发了一个简单的 Web 应用来展示自己的名字。但铁柱还不知道的是，他使用的模板渲染方式存在安全漏洞。攻击者可以利用这个漏洞执行任意代码，甚至读取服务器上的敏感文件。

## Docker 与 CI/CD

在项目根目录构建并启动：

```sh
docker build -f docker/Dockerfile -t tiezhu-py-ssti:local .
docker run --rm -p 127.0.0.1:30000:80 -e 'GZCTF_FLAG=flag{local_test}' tiezhu-py-ssti:local
```

访问 <http://localhost:30000/>。

向 `main` 推送时，GitHub Actions 发布 `ghcr.io/<owner>/<repo>:latest`，GitLab CI 发布 `$CI_REGISTRY_IMAGE:latest`。
GitHub 使用内置 `GITHUB_TOKEN`，需允许 Actions 写入对应的 GHCR 包；GitLab 需启用 Container Registry，并配置支持 TLS DinD 的特权 Docker Runner（共享 `/certs/client`）。
