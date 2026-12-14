@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
echo =====================================================================
echo   双路由足球量化离线终端 v4.1 — Windows 独立单文件 EXE 一键打包工具
echo =====================================================================
echo.

cd /d "%~dp0"
if not exist "..\jc_causal_v31_strict2c1_offline_app.html" (
    echo [错误] 未在上级目录找到 jc_causal_v31_strict2c1_offline_app.html
    pause
    exit /b 1
)

python --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未检测到 Python 3，请先安装 Python 3.9+ 并勾选 Add Python to PATH。
    pause
    exit /b 1
)

echo [1/4] 创建并激活隔离虚拟环境 (.venv)...
if not exist ".venv" (
    python -m venv .venv
)
call .venv\Scripts\activate.bat

echo [2/4] 安装打包依赖 (pywebview + pyinstaller)...
pip install --upgrade pip -q
pip install pywebview pyinstaller -q
if errorlevel 1 (
    echo [错误] 依赖安装失败，请检查网络连接或切换国内镜像源:
    echo        pip install -i https://pypi.tuna.tsinghua.edu.cn/simple pywebview pyinstaller
    pause
    exit /b 1
)

echo [3/4] 复制最新 v4.1 离线 HTML 并编译独立单文件 EXE...
copy /y "..\jc_causal_v31_strict2c1_offline_app.html" ".\jc_causal_v31_strict2c1_offline_app.html" >nul
pyinstaller --noconfirm --clean --onefile --noconsole ^
    --name "双路由足球量化终端_v4.1" ^
    --add-data "jc_causal_v31_strict2c1_offline_app.html;." ^
    desktop_launcher.py

if errorlevel 1 (
    echo [错误] PyInstaller 编译失败，请查看上方日志。
    pause
    exit /b 1
)

echo.
echo [4/4] 打包成功！
echo 输出文件位置: %cd%\dist\双路由足球量化终端_v4.1.exe
echo 该 EXE 可拷贝至任意 Windows 10/11 电脑完全断网离线运行，数据自动持久化保存。
echo.
pause
