@echo off
setlocal
cd /d "%~dp0"

echo ============================================
echo   一键推送圣诞树到 GitHub Pages
echo   仓库：https://github.com/snow-384/tree
echo ============================================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo [x] 这台电脑没装 Git。
    echo     去 https://git-scm.com/download/win 下载安装，一路默认下一步装完，
    echo     然后重新双击本文件。
    echo.
    pause
    exit /b 1
)

echo [1/5] 初始化本地仓库...
if not exist ".git" git init

echo [2/5] 暂存全部文件（会保留 vendor 目录结构）...
git add -A

echo [3/5] 提交...
git -c user.name="snow-384" -c user.email="snow-384@users.noreply.github.com" commit -m "deploy christmas tree" 2>nul
if errorlevel 1 echo      （没有新改动也继续）

echo [4/5] 设置远程仓库...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/snow-384/tree.git
git branch -M main

echo [5/5] 推送（第一次会弹窗让你登录 GitHub）...
echo.
git push -u origin main --force

if errorlevel 1 (
    echo.
    echo [x] 推送失败。常见原因：
    echo     1. 没登录 / 密码不对：现在要填的是 Personal Access Token，不是账号密码；
    echo     2. 网络连不上 github.com：挂代理再试。
    echo.
) else (
    echo.
    echo [√] 推送成功。等 1~2 分钟，打开
    echo     https://snow-384.github.io/tree/
    echo     按 Ctrl+F5 强制刷新看看。
    echo.
)

pause
