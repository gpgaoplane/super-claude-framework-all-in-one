: << 'CMDBLOCK'
@echo off
REM Cross-platform polyglot wrapper. CMD runs batch portion, bash runs Unix portion.
REM Usage: run-hook.cmd <script-name> [args...]

if "%~1"=="" (
    echo run-hook.cmd: missing script name >&2
    exit /b 1
)

set "HOOK_DIR=%~dp0"

if exist "C:\Program Files\Git\bin\bash.exe" (
    "C:\Program Files\Git\bin\bash.exe" -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    "C:\Program Files (x86)\Git\bin\bash.exe" -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
where bash >nul 2>nul
if %ERRORLEVEL% equ 0 (
    bash -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\" 2>/dev/null || echo \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
echo run-hook.cmd: no bash interpreter found. Install Git for Windows. >&2
exit /b 1
CMDBLOCK

# Unix: run the named script directly
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
SCRIPT_NAME="$1"
shift
exec bash "${SCRIPT_DIR}/${SCRIPT_NAME}" "$@"
