@echo off
:: Ask the user for the folder path
set /p folderPath=Enter the folder path whose timestamps you want to modify: 

:: Check if folder exists
if not exist "%folderPath%" (
    echo ❗ The folder path you entered does not exist. Exiting.
    pause
    exit /b
)

:: Ask the user for the new timestamp
set /p dateInput=Enter the new timestamp (e.g., 2024-05-01 10:30): 

:: Call PowerShell to update Creation, Modified, and Last Access timestamps recursively
powershell -Command ^
    "$targetDate = [datetime]::Parse('%dateInput%');" ^
    "Get-ChildItem -Path '%folderPath%' -Recurse -Force | ForEach-Object { " ^
        "try { " ^
            "$_.CreationTime = $targetDate; " ^
            "$_.LastWriteTime = $targetDate; " ^
            "$_.LastAccessTime = $targetDate " ^
        "} catch { Write-Host 'Failed to update:' $_.FullName -ForegroundColor Yellow }" ^
    "};" ^
    "Write-Host '✔️ All timestamps successfully updated!' -ForegroundColor Green"

pause
