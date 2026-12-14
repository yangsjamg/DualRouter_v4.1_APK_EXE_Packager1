# 双路由足球量化终端 v4.1 — Android APK & Windows EXE 一键离线打包工具包

本工具包基于 **100% 离线自包含应用 `jc_causal_v31_strict2c1_offline_app.html`** 构建，打包出的 Windows EXE 与 Android APK 均**无需联网、无需后台服务器、无需安装数据库**，所有导入记录与复盘账本自动持久化保存在本地。

## 目录结构
- `jc_causal_v31_strict2c1_offline_app.html`：v4.1 核心离线单文件应用（已内置 142 场真实样本 + `JC-Causal v3.1` 严苛 2 串 1 与 100% 同水跨庄引擎 + 非竞彩 `v3.6`）
- `windows_exe/desktop_launcher.py`：PyWebView 桌面端封装入口（支持本地持久化存储，关闭重开数据不丢失）
- `windows_exe/build_windows_exe.bat`：Windows 单文件 EXE 一键打包脚本
- `android_apk/capacitor.config.json`：Capacitor 安卓原生外壳配置
- `android_apk/build_android_apk.bat`：Windows 电脑本地一键编译 APK 脚本
- `android_apk/build_android_apk.sh`：macOS / Linux 本地一键编译 APK 脚本
- `.github/workflows/build_apk.yml`：**零环境云端自动编译 APK 工作流**（无需在电脑安装 Android Studio）

---

## 一、Windows 独立单文件 EXE 一键打包（约 1 分钟）
1. 确保 Windows 10/11 电脑已安装 **Python 3.9+**（安装时勾选 `Add Python to PATH`）。
2. 解压本压缩包后，进入 `windows_exe` 文件夹，**双击运行 `build_windows_exe.bat`**。
3. 脚本会自动创建虚拟环境、安装 `pywebview` 和 `pyinstaller` 并完成打包。
4. 完成后在 `windows_exe\dist\` 目录下获取 **`双路由足球量化终端_v4.1.exe`**，拷到任何 Windows 电脑即可双击离线运行。

## 二、Android 离线 APK 打包（二选一）

### 方式 A：零环境 GitHub Actions 云端自动编译（强烈推荐，不用装 Android Studio）
1. 在 GitHub 新建一个私有仓库（Private Repo），将本压缩包解压后的全部文件上传（`.github/workflows/build_apk.yml` 已自动放在根目录，直接推送即可识别）。
2. 在 GitHub 仓库页面点击 **Actions** -> 选择 **Build Offline Android APK (DualRouter v4.1)** -> 点击 **Run workflow**。
3. 等待约 2 分钟编译完成，在页面底部的 **Artifacts** 中直接下载 `DualRouter_v4.1_Offline_APK`，解压得到 APK 传到手机安装即可。

### 方式 B：本机一键编译 APK
1. 电脑安装 **Node.js 18+**、**JDK 17** 以及 **Android Studio（含 Android SDK）**，配置 `ANDROID_HOME` 环境变量。
2. Windows 用户双击 `android_apk\build_android_apk.bat`；macOS/Linux 用户在终端运行 `bash android_apk/build_android_apk.sh`。
3. 完成后在 `android_apk\` 目录直接生成 **`双路由足球量化终端_v4.1.apk`**。
