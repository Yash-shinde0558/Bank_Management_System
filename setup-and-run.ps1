$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $MyInvocation.MyCommand.Path
$mysql = Get-Command mysql -ErrorAction SilentlyContinue
if (-not $mysql) {
    throw 'MySQL Server client was not found. Install MySQL Server 8.0 or newer and make mysql.exe available in PATH.'
}

$hostName = if ($env:BANK_DB_HOST) { $env:BANK_DB_HOST } else { '127.0.0.1' }
$port = if ($env:BANK_DB_PORT) { $env:BANK_DB_PORT } else { '3306' }
$dbUser = $env:BANK_DB_USER
if ([string]::IsNullOrWhiteSpace($dbUser)) {
    $dbUser = Read-Host 'MySQL user (press Enter for root)'
    if ([string]::IsNullOrWhiteSpace($dbUser)) { $dbUser = 'root' }
}

if ($env:BANK_DB_PASSWORD) {
    $dbPassword = $env:BANK_DB_PASSWORD
} else {
    $securePassword = Read-Host "Password for MySQL user $dbUser" -AsSecureString
    $passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
    try { $dbPassword = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer) }
}

try {
    $env:MYSQL_PWD = $dbPassword
    $env:BANK_DB_URL = "jdbc:mysql://${hostName}:${port}/bankSystem"
    $env:BANK_DB_USER = $dbUser
    $env:BANK_DB_PASSWORD = $dbPassword

    $ping = & mysqladmin --host=$hostName --port=$port --user=$dbUser ping 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "MySQL is not responding at ${hostName}:${port}. Start the MySQL Server service, then run this script again. Details: $ping"
    }

    $startInfo = [System.Diagnostics.ProcessStartInfo]::new()
    $startInfo.FileName = $mysql.Source
    $startInfo.Arguments = "--protocol=TCP --host=$hostName --port=$port --user=$dbUser --default-character-set=utf8mb4"
    $startInfo.UseShellExecute = $false
    $startInfo.RedirectStandardInput = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $process = [System.Diagnostics.Process]::Start($startInfo)
    $sql = Get-Content -LiteralPath (Join-Path $project 'database\setup-db.sql') -Raw
    $process.StandardInput.Write($sql)
    $process.StandardInput.Close()
    $output = $process.StandardOutput.ReadToEnd()
    $errorOutput = $process.StandardError.ReadToEnd()
    $process.WaitForExit()
    if ($process.ExitCode -ne 0) {
        throw "Database setup failed: $errorOutput`n$output"
    }
    Write-Host 'Database schema is ready. Starting the bank application...'
    & (Join-Path $project 'run.ps1')
} finally {
    Remove-Item Env:MYSQL_PWD -ErrorAction SilentlyContinue
    Remove-Item Env:BANK_DB_PASSWORD -ErrorAction SilentlyContinue
}

