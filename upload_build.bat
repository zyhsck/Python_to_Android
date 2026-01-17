@echo off
chcp 65001
title GitHub Actions 一键打包工具
color 0A
echo.
echo ╔══════════════════════════════════════════════╗
echo ║    GitHub Actions 自动打包APK               ║
echo ║    版本 2.0 - 自动上传并构建                ║
echo ╚══════════════════════════════════════════════╝
echo.

:menu
echo 请选择操作：
echo.
echo  [1] 初始化项目（首次使用）
echo  [2] 上传并打包（自动推送到GitHub）
echo  [3] 手动触发构建
echo  [4] 下载最新APK
echo  [5] 退出
echo.

set /p choice=请选择 [1-5]: 

if "%choice%"=="1" goto init_project
if "%choice%"=="2" goto upload_and_build
if "%choice%"=="3" goto trigger_manual
if "%choice%"=="4" goto download_apk
if "%choice%"=="5" exit
goto menu

:init_project
echo 正在初始化项目...

REM 创建必要的目录
if not exist ".github\workflows" mkdir .github\workflows
if not exist ".github\workflows\build-apk.yml" (
    echo 正在创建GitHub Actions工作流...
    call :create_workflow_file
)

REM 创建示例main.py
if not exist "main.py" (
    echo 正在创建示例 main.py...
    (
echo import flet as ft
echo.
echo def main(page: ft.Page):
echo     page.title = "GitHub打包示例"
echo     page.theme_mode = ft.ThemeMode.LIGHT
echo     page.vertical_alignment = ft.MainAxisAlignment.CENTER
echo     page.horizontal_alignment = ft.CrossAxisAlignment.CENTER
echo.    
echo     counter = ft.Text("0", size=50, weight=ft.FontWeight.BOLD)
echo.    
echo     def increment(e):
echo         counter.value = str(int(counter.value) + 1)
echo         page.update()
echo.    
echo     def decrement(e):
echo         counter.value = str(int(counter.value) - 1)
echo         page.update()
echo.    
echo     page.add(
echo         ft.Column([
echo             ft.Icon(ft.icons.ANDROID, size=60, color=ft.colors.GREEN),
echo             ft.Text("GitHub Actions自动构建", size=20),
echo             ft.Divider(height=20),
echo             ft.Row([
echo                 ft.IconButton(ft.icons.REMOVE, on_click=decrement),
echo                 counter,
echo                 ft.IconButton(ft.icons.ADD, on_click=increment),
echo             ], alignment=ft.MainAxisAlignment.CENTER),
echo             ft.Text("计数器应用", size=12, color=ft.colors.GREY),
echo         ], spacing=20)
echo     )
echo.
echo ft.app(target=main)
    ) > main.py
)

REM 创建requirements.txt
if not exist "requirements.txt" (
    echo flet^>=0.20.0 > requirements.txt
)

REM 创建README.md
if not exist "README.md" (
    (
echo # 自动APK构建项目
echo.
echo 这个项目通过GitHub Actions自动将Python应用打包为Android APK。
echo.
echo ## 使用方法
echo.
echo 1. 运行 `build.bat`
echo 2. 选择"上传并打包"
echo 3. 等待构建完成
echo 4. 在GitHub Actions页面下载APK
echo.
echo ## 本地测试
echo ```bash
echo python main.py
echo ```
echo.
echo ## 自动构建
echo 每次推送到main分支或手动触发都会自动构建APK。
    ) > README.md
)

echo.
echo 项目初始化完成！
echo 请修改 main.py 为你的应用代码
pause
goto menu

:upload_and_build
echo 正在检查Git仓库...

REM 检查是否在Git仓库中
git status >nul 2>nul
if errorlevel 1 (
    echo 未找到Git仓库，正在初始化...
    git init
    git add .
    git commit -m "初始提交"
    
    echo 请输入GitHub仓库地址（例如：https://github.com/用户名/仓库名.git）：
    set /p repo_url=仓库URL: 
    
    git remote add origin %repo_url%
    git push -u origin main
) else (
    echo 正在提交更改...
    git add .
    git commit -m "自动提交: %date% %time%"
    git push origin main
)

echo.
echo 代码已推送到GitHub！
echo.
echo 正在打开GitHub Actions页面...
start "https://github.com/%username%/%repository%/actions"

echo.
echo 请等待3-5分钟构建完成...
echo 然后在Actions页面下载APK
pause
goto menu

:create_workflow_file
(
echo name: Build Android APK
echo.
echo on:
echo   workflow_dispatch:
echo   push:
echo     branches: [ main ]
echo.
echo jobs:
echo   build:
echo     runs-on: ubuntu-latest
echo.    
echo     steps:
echo     - name: 检出代码
echo       uses: actions/checkout@v4
echo.      
echo     - name: 设置Python
echo       uses: actions/setup-python@v4
echo       with:
echo         python-version: '3.10'
echo.      
echo     - name: 安装依赖
echo       run: |
echo         sudo apt-get update
echo         sudo apt-get install -y \
echo           python3-pip \
echo           build-essential \
echo           git \
echo           zip \
echo           unzip \
echo           openjdk-17-jdk
echo.      
echo     - name: 安装Buildozer
echo       run: pip3 install buildozer
echo.      
echo     - name: 构建APK
echo       run: |
echo         buildozer init ^|^| true
echo         buildozer android debug
echo.      
echo     - name: 上传APK
echo       uses: actions/upload-artifact@v4
echo       with:
echo         name: app-apk
echo         path: bin/*.apk
) > .github\workflows\build-apk.yml
goto :eof

:trigger_manual
echo 正在打开GitHub Actions手动触发页面...
echo 请点击"Run workflow"按钮
start "https://github.com/%username%/%repository%/actions/workflows/build-apk.yml"
pause
goto menu

:download_apk
echo 正在打开最新APK下载页面...
start "https://github.com/%username%/%repository%/actions"
pause
goto menu