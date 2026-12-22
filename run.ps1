$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $MyInvocation.MyCommand.Path
$classes = Join-Path $project 'work-classes'
if (Test-Path -LiteralPath $classes) { Remove-Item -LiteralPath $classes -Recurse -Force }
New-Item -ItemType Directory -Path $classes | Out-Null
$sources = Get-ChildItem -LiteralPath (Join-Path $project 'src') -Recurse -Filter '*.java' | ForEach-Object { $_.FullName }
& javac -encoding UTF-8 -d $classes $sources
if ($LASTEXITCODE -ne 0) { throw "Compilation failed with exit code $LASTEXITCODE" }
$classpath = "$classes;$(Join-Path $project 'src')"
$libDir = Join-Path $project 'lib'
if (Test-Path -LiteralPath $libDir) {
    $jars = Get-ChildItem -LiteralPath $libDir -Filter '*.jar' -File | ForEach-Object { $_.FullName }
    if ($jars) { $classpath += ';' + ($jars -join ';') }
}
Write-Host 'Compilation succeeded. Starting the login window...'
& java -cp $classpath bank.management.system.Login
