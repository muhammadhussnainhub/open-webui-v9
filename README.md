# Open WebUI v9

Two files, based on upstream Open WebUI **v0.13.5**.

The files are too large for a normal Git commit (`webui-backend.py` is over GitHub's 100 MB limit), so they are attached to the [v9 release](https://github.com/muhammadhussnainhub/open-webui-v9/releases/tag/v9).

## Download

- [webui-frontend.html](https://github.com/muhammadhussnainhub/open-webui-v9/releases/download/v9/webui-frontend.html)
- [webui-backend.py](https://github.com/muhammadhussnainhub/open-webui-v9/releases/download/v9/webui-backend.py)
- [run.bat](https://github.com/muhammadhussnainhub/open-webui-v9/releases/download/v9/run.bat) (Windows)

## Windows

`python3.11` is not a Windows command. Install **Python 3.12** from https://www.python.org/downloads/ and check **Add python.exe to PATH**. Do not use Python 3.13 or newer.

Put `webui-frontend.html`, `webui-backend.py`, and `run.bat` in the same folder. Then either double-click `run.bat`, or in Command Prompt:

```bat
py -3.12 webui-backend.py
```

## macOS / Linux

```bash
python3.12 webui-backend.py
```

Then open http://127.0.0.1:8080/

The first launch needs a network connection. It creates `.webui-v9/`, extracts the embedded package, and installs the slim runtime. Later launches reuse that environment.

Optional:

- `WEBUI_FULL=1` installs the full upstream dependency set (multi-GB: torch, local embeddings, Faster-Whisper, Chroma).
- `PORT` and `HOST` change the listen address. Default is `0.0.0.0:8080`.

Open WebUI branding and license are preserved: https://docs.openwebui.com/license
