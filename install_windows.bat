@echo off
REM =============================================================================
REM Sequence Renamer - Installation Script (Windows)
REM Extension CEP for Adobe Premiere Pro
REM =============================================================================
REM EN: This script installs the Sequence Renamer extension for Premiere Pro
REM FR: Ce script installe l'extension Sequence Renamer pour Premiere Pro
REM =============================================================================

echo.
echo ==============================================
echo   Sequence Renamer - Installation (Windows)
echo ==============================================
echo.

REM Define paths / Definition des chemins
REM Install per-user so the installer never requires Windows administrator rights.
set EXTENSION_NAME=PremiereSequenceRenamer
set SOURCE_DIR=%~dp0
set EXTENSIONS_DIR=%APPDATA%\Adobe\CEP\extensions
set TARGET_DIR=%EXTENSIONS_DIR%\%EXTENSION_NAME%
set NO_PAUSE=0

REM Plugin Manager passes this option when it starts the installer invisibly.
if /I "%~1"=="--no-pause" set NO_PAUSE=1

if "%APPDATA%"=="" goto :missingAppData

REM Create extensions directory / Creation du repertoire d'extensions
echo [1/3] Creating extensions directory...
echo       Creation du repertoire d'extensions...
if not exist "%EXTENSIONS_DIR%" mkdir "%EXTENSIONS_DIR%"
if errorlevel 1 goto :createDirectoryFailed

REM Copy extension / Copie de l'extension
echo [2/3] Copying extension...
echo       Copie de l'extension...
if not exist "%TARGET_DIR%" goto :copyExtension
echo       Extension exists. Replacing... / L'extension existe. Remplacement...
rmdir /s /q "%TARGET_DIR%"
if exist "%TARGET_DIR%" goto :removeFailed

:copyExtension
xcopy "%SOURCE_DIR%*" "%TARGET_DIR%\" /E /I /Y /Q >nul
if errorlevel 1 goto :copyFailed

REM Enable debug mode / Activation du mode debug
echo [3/3] Enabling debug mode...
echo       Activation du mode debug...
for /L %%V in (7,1,20) do reg add "HKEY_CURRENT_USER\Software\Adobe\CSXS.%%V" /v PlayerDebugMode /t REG_SZ /d 1 /f >nul 2>&1
if errorlevel 1 goto :debugFailed

echo.
echo ==============================================
echo   Installation complete! / Installation terminee !
echo ==============================================
echo.
echo Next steps / Prochaines etapes:
echo   1. Restart Adobe Premiere Pro / Redemarrez Adobe Premiere Pro
echo   2. Go to Window ^> Extensions ^> Sequence Renamer
echo      Allez dans Fenetre ^> Extensions ^> Sequence Renamer
echo.
echo To uninstall / Pour desinstaller:
echo   delete the folder "%TARGET_DIR%"
echo.
if "%NO_PAUSE%"=="0" pause
exit /b 0

:missingAppData
echo.
echo ERROR: APPDATA is unavailable, so the user CEP folder cannot be found.
echo ERREUR : APPDATA est indisponible, le dossier CEP utilisateur est introuvable.
goto :failed

:createDirectoryFailed
echo.
echo ERROR: Unable to create "%EXTENSIONS_DIR%".
echo ERREUR : Impossible de creer "%EXTENSIONS_DIR%".
goto :failed

:removeFailed
echo.
echo ERROR: Unable to replace "%TARGET_DIR%". Close Premiere Pro and try again.
echo ERREUR : Impossible de remplacer "%TARGET_DIR%". Fermez Premiere Pro puis reessayez.
goto :failed

:copyFailed
echo.
echo ERROR: Extension files could not be copied to "%TARGET_DIR%".
echo ERREUR : Les fichiers de l'extension n'ont pas pu etre copies dans "%TARGET_DIR%".
goto :failed

:debugFailed
echo.
echo ERROR: Unable to enable Adobe CEP debug mode.
echo ERREUR : Impossible d'activer le mode debug Adobe CEP.

:failed
echo Installation failed. / L'installation a echoue.
if "%NO_PAUSE%"=="0" pause
exit /b 1
