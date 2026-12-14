import os
import sys
import webview

APP_TITLE = "双路由足球量化离线终端 v4.1 (JC-Causal v3.1 + 跨庄双翼 v3.6)"
HTML_NAME = "jc_causal_v31_strict2c1_offline_app.html"

def get_html_path():
    if getattr(sys, "frozen", False) and hasattr(sys, "_MEIPASS"):
        return os.path.join(sys._MEIPASS, HTML_NAME)
    here = os.path.dirname(os.path.abspath(__file__))
    cand1 = os.path.join(here, HTML_NAME)
    if os.path.exists(cand1):
        return cand1
    return os.path.abspath(os.path.join(here, "..", HTML_NAME))

def get_storage_dir():
    base = os.environ.get("LOCALAPPDATA") or os.path.expanduser("~")
    path = os.path.join(base, "DualRouterQuant_v41", "webview_storage")
    os.makedirs(path, exist_ok=True)
    return path

def main():
    html_path = get_html_path()
    if not os.path.exists(html_path):
        raise FileNotFoundError(f"未找到离线应用文件: {html_path}")
    url = "file:///" + html_path.replace("\\", "/")
    webview.create_window(
        title=APP_TITLE,
        url=url,
        width=1360,
        height=880,
        min_size=(1024, 680),
        confirm_close=False,
    )
    webview.start(private_mode=False, storage_path=get_storage_dir())

if __name__ == "__main__":
    main()
