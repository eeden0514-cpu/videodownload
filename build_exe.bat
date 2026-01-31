@echo off
chcp 65001
echo ========================================================
echo  Video Downloader - EXE 빌드 스크립트
echo ========================================================
echo.

echo [1/3] 가상환경 확인 및 라이브러리 설치 중...
if not exist .venv (
    echo 가상환경을 생성합니다...
    python -m venv .venv
)
call .venv\Scripts\activate
pip install -r requirements.txt

echo.
echo [2/3] EXE 파일 생성 중 (PyInstaller)...
pyinstaller --noconfirm --onefile --windowed --name "VideoDownloader_NVENC" --icon=NONE main.py

echo.
echo [3/3] 정리 작업...
echo 빌드가 완료되었습니다! 'dist' 폴더 안에 'VideoDownloader_NVENC.exe'가 있습니다.
echo.
echo ⚠️ 중요: 이 프로그램을 실행하려면 'ffmpeg.exe'가 같은 폴더에 있어야 합니다!
echo.
pause