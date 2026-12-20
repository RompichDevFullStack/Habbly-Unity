@echo off
rem Cree le depot PUBLIC des releases sur GitHub (une seule fois) et remplit config.json.
rem Il ne contient que ce README : jamais ton code.
cd /d "%~dp0"
where gh >nul 2>nul || (echo Installe d abord GitHub CLI : https://cli.github.com puis lance "gh auth login" & pause & exit /b 1)
if not exist .git (git init -b main & git add README.md & git -c user.name=HabblyDofus -c user.email=habbly@users.noreply.github.com commit -m "HabblyDofus")
gh repo create HabblyDofus --public --source . --remote origin --push --description "Bot de peche Dofus - telechargez HabblyDofus.exe dans Releases"
for /f %%u in ('gh api user -q .login') do set PSEUDO=%%u
powershell -NoProfile -Command "$c = Get-Content ..\config.json -Raw | ConvertFrom-Json; $c.depot_github = '%PSEUDO%/HabblyDofus'; $c | ConvertTo-Json | Set-Content ..\config.json -Encoding UTF8"
echo.
echo Depot : https://github.com/%PSEUDO%/HabblyDofus  (config.json mis a jour)
echo Lance maintenant pecheur\Publier.bat pour publier la premiere version.
pause
