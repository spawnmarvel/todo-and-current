# Version: 1.3
# Idempotently installs or upgrades Zabbix Agent 2 7.0.32 via MSI using the runtime computer name.

$ErrorActionPreference = "Stop"

# $MsiPath = "\\server\share\zabbix_agent2-7.0.32-windows-amd64-openssl.msi"
$MsiPath = "C:\Temp\zabbix_agent2-7.0.32-windows-amd64-openssl.msi"
$LogPath = "C:\Windows\Temp\zabbix-agent2-install.log"
$TargetVersion = "7.0.32"
$ServiceName = "Zabbix Agent 2"
$HostName = $env:COMPUTERNAME

$InstalledProduct = Get-CimInstance -ClassName Win32_Product -Filter "Name LIKE 'Zabbix Agent 2%'" -ErrorAction SilentlyContinue

if ($InstalledProduct -and ($InstalledProduct.Version -like "$TargetVersion*")) {
    Write-Output "Zabbix Agent 2 ($($InstalledProduct.Version)) already installed. Skipping MSI install."

    $Service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue
    if ($Service -and $Service.Status -ne "Running") {
        Start-Service -Name $ServiceName
    }
    exit 0
}

if (-not (Test-Path -LiteralPath $MsiPath -PathType Leaf)) {
    Write-Output "$MsiPath not found"
    exit 1
}

Write-Output "$MsiPath found. Installing Zabbix Agent 2 $TargetVersion..."

$Arguments = @(
    "/i", "`"$MsiPath`"",
    "/qn",
    "/norestart",
    "SERVER=`"10.68.68.12`"",
    "SERVERACTIVE=`"10.68.68.13`"",
    "HOSTNAME=`"$HostName`"",
    "ENABLEPATH=1",
    "/l*v", "`"$LogPath`""
)

$Process = Start-Process -FilePath "msiexec.exe" -ArgumentList $Arguments -Wait -NoNewWindow -PassThru
exit $Process.ExitCode