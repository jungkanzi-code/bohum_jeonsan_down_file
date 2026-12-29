@echo off
chcp 65001 >nul
title 윈도우 OCR(한국어) 설치
setlocal
set "SELF=%~f0"
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
set "CHECK=$null = [Windows.Media.Ocr.OcrEngine, Windows.Foundation, ContentType=WindowsRuntime]; $null = [Windows.Globalization.Language, Windows.Foundation, ContentType=WindowsRuntime]; if ([Windows.Media.Ocr.OcrEngine]::IsLanguageSupported([Windows.Globalization.Language]::new('ko'))) { exit 0 } else { exit 1 }"

"%PS%" -NoProfile -Command "%CHECK%" >nul 2>&1
if not errorlevel 1 (
  echo 윈도우 OCR^(한국어^)이 이미 설치되어 있습니다.
  goto end
)

net session >nul 2>&1
if errorlevel 1 (
  echo 관리자 권한을 묻는 창이 나오면 [예]를 눌러 주세요.
  "%PS%" -NoProfile -Command "try { Start-Process -FilePath $env:ComSpec -ArgumentList ('/c \"\"' + $env:SELF + '\"\"') -Verb RunAs -ErrorAction Stop } catch { exit 1 }"
  if errorlevel 1 (
    echo 관리자 권한을 허용하지 않아 설치하지 않았습니다.
    goto end
  )
  exit /b
)

echo Microsoft에서 윈도우 OCR^(한국어^)을 내려받아 설치합니다. 창을 닫지 마세요.
"%PS%" -NoProfile -Command "try { $null = Add-WindowsCapability -Online -Name 'Language.OCR~~~ko-KR~0.0.1.0' -ErrorAction Stop } catch { Write-Host $_.Exception.Message; exit 1 }"
if errorlevel 1 (
  echo 설치하지 못했습니다. 인터넷 연결과 윈도우 업데이트를 확인한 뒤 다시 실행해 주세요.
  goto end
)
echo 설치가 끝났습니다. 보험전산을 다시 실행해 주세요.

:end
echo.
pause
