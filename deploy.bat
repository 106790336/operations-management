@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

:: ============================================
:: 运营管理系统 - 一键部署脚本 (Windows版)
:: ============================================

color 0A
cls

echo.
echo ═════════════════════════════════════════════════════
echo.
echo      运营管理系统 - 一键部署脚本 v1.0 (Windows)
echo.
echo      目标：零成本云端部署
echo      平台：Railway(后端) + Vercel(前端)
echo.
echo ═════════════════════════════════════════════════════
echo.

:: 检查Git
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] Git未安装
    echo [信息] 请从 https://git-scm.com/download/win 下载安装
    pause
    exit /b 1
)

:: 检查Node
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] Node.js未安装
    echo [信息] 请从 https://nodejs.org/ 下载安装
    pause
    exit /b 1
)

:: 检查Python
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] Python未安装
    echo [信息] 请从 https://www.python.org/downloads/ 下载安装
    pause
    exit /b 1
)

echo [成功] 所有必需工具已安装
echo.

:: 选择操作模式
echo 请选择操作模式：
echo   1) 首次部署（需要配置后端URL）
echo   2) 更新部署（已有后端URL）
echo   3) 仅本地测试
echo.
set /p mode_choice="请选择 [1-3]: "

if "%mode_choice%"=="1" (
    echo.
    echo [警告] 首次部署流程：
    echo   1. 先部署后端到Railway，获取URL
    echo   2. 再配置前端，部署到Vercel
    echo.
    set /p has_url="是否已部署后端到Railway并获取URL？(y/n): "
    
    if /i "!has_url!"=="y" (
        set /p backend_url="请输入Railway后端URL（如：https://xxx.up.railway.app）: "
        echo.
        echo [信息] 请手动修改以下文件中的URL：
        echo   - frontend/.env.production
        echo   - frontend/vercel.json
        echo   - vercel.json
        echo.
        echo 将 https://your-backend-url.railway.app 替换为 !backend_url!
        echo.
    ) else (
        echo.
        echo [信息] 请按以下步骤操作：
        echo   1. 访问 https://railway.app 并登录
        echo   2. 创建新项目，选择GitHub仓库
        echo   3. 等待部署完成，获取域名
        echo   4. 重新运行本脚本
        pause
        exit /b 0
    )
)

if "%mode_choice%"=="3" (
    echo.
    echo [信息] 启动本地开发环境...
    start cmd /k "cd backend && python app.py"
    cd frontend
    call npm install
    call npm run dev
    exit /b 0
)

:: Git操作
echo.
echo ═════════════════════════════════════════════════════
echo 步骤 2/5：代码提交到GitHub
echo ═════════════════════════════════════════════════════
echo.

if not exist .git (
    echo [信息] 初始化Git仓库...
    git init
    git branch -M main
)

git remote | findstr origin >nul
if %errorlevel% neq 0 (
    echo.
    set /p repo_url="请输入GitHub仓库地址: "
    git remote add origin !repo_url!
)

echo [信息] 检查文件变更...
git add .

git diff --staged --quiet
if %errorlevel% equ 0 (
    echo [警告] 没有文件变更，跳过提交
) else (
    for /f "tokens=*" %%i in ('powershell -Command "Get-Date -Format 'yyyy-MM-dd HH:mm:ss'"') do set timestamp=%%i
    set commit_msg=部署更新 - !timestamp!
    set /p custom_msg="提交信息 [!commit_msg!]: "
    if not "!custom_msg!"=="" set commit_msg=!custom_msg!
    
    git commit -m "!commit_msg!"
    echo [成功] 代码已提交
)

echo [信息] 推送到GitHub...
git push -u origin main 2>nul || git push origin main

echo [成功] 代码已推送到GitHub

:: 部署提示
echo.
echo ═════════════════════════════════════════════════════
echo 步骤 3/5 和 4/5：云端部署
echo ═════════════════════════════════════════════════════
echo.

where railway >nul 2>&1
if %errorlevel% equ 0 (
    echo [信息] 正在使用Railway CLI部署后端...
    railway up
) else (
    echo [警告] 未安装Railway CLI
    echo.
    echo 请手动部署后端：
    echo   1. 访问 https://railway.app
    echo   2. 使用GitHub登录
    echo   3. 点击 'New Project' → 'Deploy from GitHub repo'
    echo   4. 选择你的仓库
    echo.
)

where vercel >nul 2>&1
if %errorlevel% equ 0 (
    echo [信息] 正在使用Vercel CLI部署前端...
    cd frontend
    vercel --prod
    cd ..
) else (
    echo [警告] 未安装Vercel CLI
    echo.
    echo 请手动部署前端：
    echo   1. 访问 https://vercel.com
    echo   2. 使用GitHub登录
    echo   3. 点击 'Add New Project'
    echo   4. 选择你的GitHub仓库
    echo   5. Root Directory 设置为 'frontend'
    echo   6. 点击 'Deploy'
    echo.
)

:: 完成
echo.
echo ═════════════════════════════════════════════════════
echo.
echo              🎉 部署流程完成！
echo.
echo   访问你的运营管理系统：
echo   - Vercel前端地址（见上方输出或控制台）
echo.
echo   默认账号：
echo   - 用户名：admin
echo   - 密码：admin123
echo.
echo   后续更新：
echo   - 修改代码后执行 git push 即可自动部署
echo.
echo ═════════════════════════════════════════════════════
echo.

pause
