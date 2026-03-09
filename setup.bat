@echo off
setlocal

set "ICON_PATH=%~dp0claude.ico"
set "REG_FILE=%TEMP%\open_with_claude_code.reg"

echo Windows Registry Editor Version 5.00 > "%REG_FILE%"
echo. >> "%REG_FILE%"
echo ; Add "Open with Claude Code" to folder context menu >> "%REG_FILE%"
echo [HKEY_CLASSES_ROOT\Directory\shell\OpenWithClaudeCode] >> "%REG_FILE%"
echo @="Open with Claude Code" >> "%REG_FILE%"
echo "Icon"="%ICON_PATH:\=\\%,0" >> "%REG_FILE%"
echo "Position"="Top" >> "%REG_FILE%"
echo. >> "%REG_FILE%"
echo [HKEY_CLASSES_ROOT\Directory\shell\OpenWithClaudeCode\command] >> "%REG_FILE%"
echo @="cmd.exe /c \"cd /d \"\"%%1\"\" ^&^& claude\"" >> "%REG_FILE%"
echo. >> "%REG_FILE%"
echo ; Add "Open with Claude Code" to folder background context menu >> "%REG_FILE%"
echo [HKEY_CLASSES_ROOT\Directory\Background\shell\OpenWithClaudeCode] >> "%REG_FILE%"
echo @="Open with Claude Code" >> "%REG_FILE%"
echo "Icon"="%ICON_PATH:\=\\%,0" >> "%REG_FILE%"
echo "Position"="Top" >> "%REG_FILE%"
echo. >> "%REG_FILE%"
echo [HKEY_CLASSES_ROOT\Directory\Background\shell\OpenWithClaudeCode\command] >> "%REG_FILE%"
echo @="cmd.exe /c \"cd /d \"\"%%v\"\" ^&^& claude\"" >> "%REG_FILE%"

echo Applying registry entries...
regedit /s "%REG_FILE%"

if %errorlevel% equ 0 (
    echo Done! Right-click a folder and look under "Show more options" to find "Open with Claude Code".
) else (
    echo Failed to apply registry entries. Try running as Administrator.
)

del "%REG_FILE%"
pause
