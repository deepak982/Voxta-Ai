@echo off
REM Voxta Management Script for Windows
REM Usage: voxta.bat [command]

setlocal enabledelayedexpansion

set "COMPOSE_FILE=docker-compose.yml"

REM Colors not fully supported in basic CMD, but we'll use echo for messages

:header
echo.
echo =================================
echo    Voxta AI Control System
echo =================================
echo.
goto :eof

:check_env
if not exist .env (
    echo [WARNING] .env file not found. Creating from .env.example...
    copy .env.example .env
    echo [WARNING] Please edit .env file with your passwords before continuing.
    exit /b 1
)
goto :eof

:start
call :header
call :check_env
if errorlevel 1 exit /b 1
echo Starting Voxta services...
docker-compose up -d
echo [SUCCESS] Services started!
echo.
call :status
goto :eof

:stop
call :header
echo Stopping Voxta services...
docker-compose down
echo [SUCCESS] Services stopped!
goto :eof

:restart
call :header
echo Restarting Voxta services...
docker-compose restart
echo [SUCCESS] Services restarted!
goto :eof

:status
echo Service Status:
echo.
docker-compose ps
goto :eof

:logs
if "%~2"=="" (
    docker-compose logs -f
) else (
    docker-compose logs -f %2
)
goto :eof

:setup_models
call :header
echo Setting up Ollama AI models...
echo.
echo 1. LLaMA 3.1 8B (recommended, 8GB RAM)
echo 2. Mistral 7B (faster, 6GB RAM)
echo.
set /p "choice=Select model (1 or 2): "

if "%choice%"=="1" (
    docker exec -it voxta-ollama ollama pull llama3.1:8b
    echo [SUCCESS] LLaMA 3.1 8B downloaded!
) else if "%choice%"=="2" (
    docker exec -it voxta-ollama ollama pull mistral:7b
    echo [SUCCESS] Mistral 7B downloaded!
) else (
    echo [ERROR] Invalid choice
    exit /b 1
)

echo.
echo Available models:
docker exec -it voxta-ollama ollama list
goto :eof

:backup_db
call :header
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
for /f "tokens=1-2 delims=/: " %%a in ('time /t') do (set mytime=%%a%%b)
set BACKUP_FILE=backup_%mydate%_%mytime%.sql
echo Creating database backup: %BACKUP_FILE%
docker exec voxta-postgres pg_dump -U admin voxta > %BACKUP_FILE%
echo [SUCCESS] Backup created: %BACKUP_FILE%
goto :eof

:restore_db
if "%~2"=="" (
    echo [ERROR] Usage: %~nx0 restore backup_file
    exit /b 1
)
call :header
echo Restoring database from: %2
docker exec -i voxta-postgres psql -U admin voxta < %2
echo [SUCCESS] Database restored!
goto :eof

:clean
call :header
echo [WARNING] This will remove all containers and volumes!
set /p "confirm=Are you sure? (yes/no): "
if /i "%confirm%"=="yes" (
    docker-compose down -v
    echo [SUCCESS] Cleanup complete!
) else (
    echo Cancelled.
)
goto :eof

:help
call :header
echo Usage: %~nx0 [command]
echo.
echo Commands:
echo   start          - Start all services
echo   stop           - Stop all services
echo   restart        - Restart all services
echo   status         - Show service status
echo   logs [service] - Show logs (optional: specific service)
echo   models         - Setup Ollama AI models
echo   backup         - Backup PostgreSQL database
echo   restore file   - Restore database from backup
echo   clean          - Remove all containers and volumes
echo   help           - Show this help
echo.
echo Examples:
echo   %~nx0 start
echo   %~nx0 logs postgres
echo   %~nx0 restore backup_20240101_120000.sql
goto :eof

REM Main logic
if "%1"=="" goto help
if /i "%1"=="start" goto start
if /i "%1"=="stop" goto stop
if /i "%1"=="restart" goto restart
if /i "%1"=="status" (
    call :header
    call :status
    goto :eof
)
if /i "%1"=="logs" goto logs %*
if /i "%1"=="models" goto setup_models
if /i "%1"=="backup" goto backup_db
if /i "%1"=="restore" goto restore_db %*
if /i "%1"=="clean" goto clean
if /i "%1"=="help" goto help
goto help
