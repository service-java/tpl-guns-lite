@echo off
chcp 65001 >nul
echo.
echo [tpl-guns-lite] 启动 Guns 单体 server（:11100，需先起 MySQL + Redis 并加载 env\dev.env）
echo.

cd /d %~dp0
cd ..

java -Xms128m -Xmx512m -Dfile.encoding=utf-8 -jar srv-jdk17-boot3-guns-server\target\srv-jdk17-boot3-guns-server.jar --spring.profiles.active=local

cd /d %~dp0
pause
