# Bouwt de Nederlandse en de Engelse site in docs/ en docs/en/
# Gebruik (vanuit deze map):  .\bouw.ps1
$ErrorActionPreference = 'Continue'   # quarto schrijft voortgang naar stderr
$root = $PSScriptRoot
$quarto = 'C:\Program Files\RStudio\resources\app\bin\quarto\bin\quarto.exe'

# Gedeelde bestanden naar de Engelse projectmap
Copy-Item "$root\stijl.css", "$root\taalknop.html" "$root\en\" -Force
New-Item -ItemType Directory -Force "$root\en\img" | Out-Null
Copy-Item "$root\img\*" "$root\en\img\" -Force

# Nederlands -> docs/
Push-Location $root
& $quarto render
Pop-Location

# Engels -> en/_site -> docs/en/
Push-Location "$root\en"
& $quarto render
Pop-Location
if (Test-Path "$root\docs\en") { Remove-Item "$root\docs\en" -Recurse -Force }
Copy-Item "$root\en\_site" "$root\docs\en" -Recurse
if (-not (Test-Path "$root\docs\.nojekyll")) { New-Item -ItemType File "$root\docs\.nojekyll" | Out-Null }
"Klaar: docs\ (NL) en docs\en\ (EN)"
