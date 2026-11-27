@echo off
setlocal
rem ============================================================
rem  Epic Games Store upload with BuildPatchTool (BPT)
rem  The agent fills the placeholders. The OWNER runs this file
rem  and types the client secret. The secret is never saved.
rem ============================================================

set BPT=%~dp0BPT\Engine\Binaries\Win64\BuildPatchTool.exe
set ORG=<ORGANIZATION_ID>
set PRODUCT=<PRODUCT_ID>
set ARTIFACT=<ARTIFACT_ID>
set CLIENT_ID=<BPT_CLIENT_ID>
set BUILD_ROOT=%~dp0build
set CLOUD_DIR=%~dp0cloud
rem Must be UNIQUE for every upload of this artifact (full and demo differ):
set BUILD_VERSION=<X.Y.Z>-win64-<full|demo>
set APP_LAUNCH=<Game>.exe

if not exist "%BPT%" (echo BuildPatchTool not found: %BPT% & pause & exit /b 1)
if not exist "%BUILD_ROOT%\%APP_LAUNCH%" (echo Executable missing in %BUILD_ROOT% & pause & exit /b 1)

echo Paste the BPT client secret and press Enter (it will not be stored):
set /p BPT_SECRET=

"%BPT%" -mode=UploadBinary -OrganizationId=%ORG% -ProductId=%PRODUCT% -ArtifactId=%ARTIFACT% ^
  -ClientId=%CLIENT_ID% -ClientSecretEnvVar=BPT_SECRET ^
  -BuildRoot="%BUILD_ROOT%" -CloudDir="%CLOUD_DIR%" ^
  -BuildVersion=%BUILD_VERSION% -AppLaunch=%APP_LAUNCH% -AppArgs=""

set BPT_SECRET=
echo.
echo Done. Next: Dev Portal - Artifacts - Make active (Windows), then Live update.
pause
