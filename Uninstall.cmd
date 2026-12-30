@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title Mint Spark
if not defined LOCALAPPDATA goto fail
set "dst=%LOCALAPPDATA%\MintSpark\Pointers"
set "key=HKCU\Control Panel\Cursors\Schemes"
set "reg=%SystemRoot%\System32\reg.exe"
set "items=01-Normal.cur 02-Help.cur 03-Working.ani 04-Busy.ani 05-Precision.cur 06-Text.cur 07-Pen.cur 08-Unavailable.cur 09-Vertical.cur 10-Horizontal.cur 11-NWSE.cur 12-NESW.cur 13-Move.cur 14-Alternate.cur 15-Link.cur 16-Location.cur 17-Person.cur Extras\18-Stars.cur Extras\19-Simple.cur Extras\20-ZoomIn.cur Extras\21-ZoomOut.cur Extras\22-Grab.cur Extras\23-Grabbing.cur Extras\24-Copy.cur Extras\25-Alias.cur Static\03-Working.cur Static\04-Busy.cur"

if not exist "%dst%\.mint-spark-v1" goto notfound
rem Keep files in place as long as any active cursor uses this folder.
"%reg%" query "HKCU\Control Panel\Cursors" >nul 2>&1 || goto fail
"%reg%" query "HKCU\Control Panel\Cursors" | "%SystemRoot%\System32\findstr.exe" /i /l /c:"\MintSpark\Pointers" /c:"Mint Spark - Day" /c:"Mint Spark - Night" >nul
if errorlevel 2 goto fail
if not errorlevel 1 goto inuse
for %%T in (Day Night) do (
  "%reg%" query "%key%" /v "Mint Spark - %%T" >nul 2>&1
  if not errorlevel 1 (
    "%reg%" delete "%key%" /v "Mint Spark - %%T" /f >nul || goto fail
  )
)
rem Only remove the named files from this package. Never delete a folder tree.
for %%T in (Day Night) do (
  for %%F in (%items%) do (
    if exist "%dst%\%%T\%%F" del /q "%dst%\%%T\%%F" || goto fail
  )
  for %%D in (Extras Static) do rmdir "%dst%\%%T\%%D" 2>nul
  rmdir "%dst%\%%T" 2>nul
)
del /q "%dst%\.mint-spark-v1" || goto fail
rmdir "%dst%" 2>nul
rmdir "%LOCALAPPDATA%\MintSpark" 2>nul
echo 已移除薄荷星糖两套方案。
pause
exit /b 0

:inuse
echo 当前仍在使用薄荷星糖。请先切换到 Windows 默认方案并点“应用”，再重新运行卸载程序。
"%SystemRoot%\System32\control.exe" main.cpl,,1
pause
exit /b 2

:notfound
echo 未发现由 Install.cmd 安装的薄荷星糖。手动添加的方案可在“鼠标属性”中删除。
pause
exit /b 3

:fail
echo 卸载未完成。请查看使用说明。
pause
exit /b 1
