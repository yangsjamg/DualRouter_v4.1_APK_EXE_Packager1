#!/usr/bin/env bash
set -euo pipefail

echo "====================================================================="
echo "  双路由足球量化离线终端 v4.1 — Android 离线 APK 一键打包工具 (macOS/Linux)"
echo "====================================================================="

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [[ ! -f "../jc_causal_v31_strict2c1_offline_app.html" ]]; then
  echo "[错误] 未在上级目录找到 jc_causal_v31_strict2c1_offline_app.html"
  exit 1
fi

command -v node >/dev/null 2>&1 || { echo "[错误] 请先安装 Node.js 18+"; exit 1; }
command -v java >/dev/null 2>&1 || { echo "[错误] 请先安装 JDK 17"; exit 1; }

echo "[1/5] 准备离线网页资源 (www/index.html)..."
mkdir -p www
cp -f "../jc_causal_v31_strict2c1_offline_app.html" "www/index.html"

echo "[2/5] 初始化 Capacitor 工程..."
[[ -f package.json ]] || npm init -y >/dev/null
npm install @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6

echo "[3/5] 同步 Android 原生外壳..."
[[ -d android ]] || npx cap add android
npx cap sync android

echo "[4/5] 编译离线 APK..."
cd android
chmod +x gradlew
./gradlew assembleDebug

echo "[5/5] 导出安装包..."
cp -f app/build/outputs/apk/debug/app-debug.apk "../双路由足球量化终端_v4.1.apk"
cd ..
echo "打包成功！输出文件: $SCRIPT_DIR/双路由足球量化终端_v4.1.apk"
