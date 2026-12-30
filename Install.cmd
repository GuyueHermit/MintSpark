@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title Mint Spark
if not defined LOCALAPPDATA goto fail
set "dst=%LOCALAPPDATA%\MintSpark\Pointers"
set "key=HKCU\Control Panel\Cursors\Schemes"
set "reg=%SystemRoot%\System32\reg.exe"
set "items=01-Normal.cur 02-Help.cur 03-Working.ani 04-Busy.ani 05-Precision.cur 06-Text.cur 07-Pen.cur 08-Unavailable.cur 09-Vertical.cur 10-Horizontal.cur 11-NWSE.cur 12-NESW.cur 13-Move.cur 14-Alternate.cur 15-Link.cur 16-Location.cur 17-Person.cur Extras\18-Stars.cur Extras\19-Simple.cur Extras\20-ZoomIn.cur Extras\21-ZoomOut.cur Extras\22-Grab.cur Extras\23-Grabbing.cur Extras\24-Copy.cur Extras\25-Alias.cur Static\03-Working.cur Static\04-Busy.cur"

rem Check both themes before copying anything.
for %%T in (Day Night) do (
  for %%F in (%items%) do (
    if not exist "%~dp0%%T\%%F" goto incomplete
  )
)
if not exist "%dst%\.mint-spark-v1" (
  if exist "%dst%\" goto conflict
  for %%T in (Day Night) do (
    "%reg%" query "%key%" /v "Mint Spark - %%T" >nul 2>&1
    if not errorlevel 1 goto conflict
  )
)
if not exist "%dst%\" mkdir "%dst%" || goto fail
>"%dst%\.mint-spark-v1" echo Mint Spark 1.0
if not exist "%dst%\.mint-spark-v1" goto fail
for %%T in (Day Night) do (
  for %%D in (Extras Static) do (
    if not exist "%dst%\%%T\%%D\" mkdir "%dst%\%%T\%%D" || goto fail
  )
  for %%F in (%items%) do (
    copy /b /y "%~dp0%%T\%%F" "%dst%\%%T\%%F" >nul || goto fail
  )
)

rem Register named schemes only. Keep the system's active choice unchanged.
for %%T in (Day Night) do (
  "%reg%" add "%key%" /v "Mint Spark - %%T" /t REG_SZ /d "%dst%\%%T\01-Normal.cur,%dst%\%%T\02-Help.cur,%dst%\%%T\03-Working.ani,%dst%\%%T\04-Busy.ani,%dst%\%%T\05-Precision.cur,%dst%\%%T\06-Text.cur,%dst%\%%T\07-Pen.cur,%dst%\%%T\08-Unavailable.cur,%dst%\%%T\09-Vertical.cur,%dst%\%%T\10-Horizontal.cur,%dst%\%%T\11-NWSE.cur,%dst%\%%T\12-NESW.cur,%dst%\%%T\13-Move.cur,%dst%\%%T\14-Alternate.cur,%dst%\%%T\15-Link.cur,%dst%\%%T\16-Location.cur,%dst%\%%T\17-Person.cur" /f >nul || goto fail
)
echo 薄荷星糖已安装。请在“指针”选项卡选择 Mint Spark - Day 或 Mint Spark - Night，然后点“应用”。
"%SystemRoot%\System32\control.exe" main.cpl,,1
exit /b 0

:incomplete
echo 文件不全。请先把压缩包全部解压，再从解压后的文件夹运行 Install.cmd。
pause
exit /b 2

:conflict
echo 发现同名的文件夹或方案，已停止安装以保留原有内容。可按使用说明手动选择文件。
pause
exit /b 3

:fail
echo 安装未完成。请查看使用说明中的手动安装方法。
pause
exit /b 1
