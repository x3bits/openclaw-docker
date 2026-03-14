@echo off
chcp 65001 >nul
cd /d "%~dp0"
setlocal EnableDelayedExpansion

set CONTAINER_NAME=openclaw-ubuntu-xfce

docker container inspect "%CONTAINER_NAME%" >nul 2>&1
if %errorlevel% neq 0 (
    echo 容器 [%CONTAINER_NAME%] 不存在，正在创建并启动...
    docker run -d --name "%CONTAINER_NAME%" ^
      -e PUID=1000 ^
      -e PGID=1000 ^
      -e TZ=CN/UTC ^
      -e LC_ALL=zh_CN.UTF-8 ^
      -p 3000:3000 ^
      -p 3001:3001 ^
      -p 18789:18789 ^
      --shm-size="1gb" ^
      -v ./openclaw:/config/.openclaw ^
      docker.1ms.run/x3bits/openclaw:ubuntu-xfce
) else (
    for /f "delims=" %%i in ('docker container inspect -f "{{.State.Running}}" "%CONTAINER_NAME%"') do set IS_RUNNING=%%i

    if "!IS_RUNNING!"=="true" (
        echo 容器 [%CONTAINER_NAME%] 已存在且正在运行，无须操作。
    ) else (
        echo 容器 [%CONTAINER_NAME%] 已存在但未启动，正在拉起...
        docker start "%CONTAINER_NAME%"
    )
)

echo.
echo 执行完毕，按任意键退出...
pause >nul
