#!/bin/bash

CONTAINER_NAME="openclaw-ubuntu-xfce"

# 1. 检查容器是否存在
# 将输出重定向到 /dev/null，如果容器不存在，inspect 会返回非 0 状态码
if ! docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    echo "容器 [$CONTAINER_NAME] 不存在，正在创建并启动..."
    docker run -d --name "$CONTAINER_NAME" \
      -e PUID=1000 \
      -e PGID=1000 \
      -e TZ=CN/UTC \
      -e LC_ALL=zh_CN.UTF-8 \
      -p 3000:3000 \
      -p 3001:3001 \
      -p 18789:18789 \
      --shm-size="1gb" \
      -v ./openclaw:/config/.openclaw \
      docker.1ms.run/x3bits/openclaw:ubuntu-xfce

else
    # 2. 如果容器已存在，获取它的运行状态
    IS_RUNNING=$(docker container inspect -f '{{.State.Running}}' "$CONTAINER_NAME")

    if [ "$IS_RUNNING" = "true" ]; then
        echo "容器 [$CONTAINER_NAME] 已存在且正在运行，无须操作。"
    else
        echo "容器 [$CONTAINER_NAME] 已存在但未启动，正在拉起..."
        docker start "$CONTAINER_NAME"
    fi
fi