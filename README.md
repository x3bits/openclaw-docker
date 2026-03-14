一个包含了Ubuntu GUI和Chrome浏览器环境的OpenClaw的docker镜像。

# 安装
## Windows
安装Docker Desktop
双击运行run.bat。 中国大陆用户如有网络问题可以双击run_cn.bat。 会自动拉取镜象并运行。

# Mac
安装一个Docker环境，保证docker命令可用。
运行 ./run.sh。 中国大陆用户如有网络问题可以运行./run_cn.sh。 会自动拉取镜象并运行。

# 使用
运行脚本已将openclaw目录映射到了容器的/config/.openclaw目录。
OpenClaw的配置可通过修改openclaw/openclaw.json来配置。也可通过docker进入容器的terminal执行openclaw的相关命令做修改。具体请查询OpenClaw官网。
浏览器访问http://localhost:18789可浏览OpenClaw的页面，访问http://localhost:3000操作OpenClaw所在的Ubuntu的GUI。

# 自己构建
## Windows
双击运行 build.bat
运行结束后双击运行 run.bat 即可用构建好的镜像启动容器。

## Mac
执行 ./build.sh
运行结束后执行 ./run.sh 即可用构建好的镜像启动容器。