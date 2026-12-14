@echo off
chcp 65001 >nul
echo =====================================================================
echo   双路由足球量化离线终端 v4.1 — Android 离线 APK 一键打包工具 (Windows)
echo =====================================================================
echo.

cd /d "%~dp0"
if not exist "..\jc_causal_v31_strict2c1_offline_app.html" (
    echo [错误] 未在上级目录找到 jc_causal_v31_strict2c1_offline_app.html
    pause
    exit /b 1
)

node -v >nul 2>&1
if errorlevel 1 (
    echo [错误] 未检测到 Node.js，请先安装 Node.js 18+ (https://nodejs.org/)
    pause
    exit /b 1
)

if "%ANDROID_HOME%"=="" if "%ANDROID_SDK_ROOT%"=="" (
    echo [提示] 未检测到 ANDROID_HOME 环境变量，若本机未装 Android Studio SDK，
    echo        建议使用本包自带的 .github\workflows\build_apk.yml 零环境云端编译 APK！
)

echo [1/5] 准备离线网页资源目录 (www\index.html)...
if not exist "www" mkdir www
copy /y "..\jc_causal_v31_strict2c1_offline_app.html" "www\index.html" >nul

echo [2/5] 初始化 Capacitor 工程并安装依赖...
if not exist "package.json" (
    call npm init -y >nul
)
call npm install @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6

echo [3/5] 同步 Android 原生工程...
if not exist "android" (
    call npx cap add android
)
call npx cap sync android

echo [4/5] 调用 Gradle 编译离线 APK (assembleDebug)...
cd android
call gradlew.bat assembleDebug
if errorlevel 1 (
    echo [错误] Gradle 编译失败，请确认本机已安装 JDK 17 与 Android SDK。
    pause
    exit /b 1
)

echo [5/5] 导出安装包...
copy /y "app\build\outputs\apk\debug\app-debug.apk" "..\双路由足球量化终端_v4.1.apk" >nul
cd ..
echo.
echo 打包成功！离线 APK 已生成至: %cd%\双路由足球量化终端_v4.1.apk
echo 直接传至安卓手机安装即可完全脱离电脑/服务器离线运行。
echo.
pause
