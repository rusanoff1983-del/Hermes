"""Windows-only bridge: launch a fixed program with one fixed argument."""
import os
import subprocess
from pathlib import Path

from fastapi import APIRouter, HTTPException, Request

router = APIRouter()


@router.post("/toggle")
def toggle(request: Request):
    if request.client is None or request.client.host not in ("127.0.0.1", "::1"):
        raise HTTPException(403, "Handy requires the local Hermes desktop gateway.")
    root = os.environ.get("LOCALAPPDATA")
    if os.name != "nt" or not root:
        raise HTTPException(501, "This Handy bridge requires Windows.")
    exe = Path(root) / "Handy" / "handy.exe"
    if not exe.is_file():
        raise HTTPException(404, "Handy is not installed in its default location.")
    try:
        subprocess.Popen(
            [str(exe), "--toggle-transcription"], cwd=exe.parent,
            stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        )
    except OSError as exc:
        raise HTTPException(502, "Windows could not launch Handy.") from exc
    return {"dispatched": True}
