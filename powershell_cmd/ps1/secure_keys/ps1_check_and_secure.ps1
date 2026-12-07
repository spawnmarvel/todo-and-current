# Version: 1.0
# Restrict folder access to:
#   - NT AUTHORITY\SYSTEM
#   - BUILTIN\Administrators

$targetPath = "C:\op\ssl\2026"

if (!(Test-Path -LiteralPath $targetPath)) {
    throw "Folder not found: $targetPath"
}

$DateTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$HostName = $env:COMPUTERNAME

Write-Host ""
Write-Host "$DateTime $HostName"
Write-Host ""

function Get-Access {
    param(
        [string]$Path = $targetPath
    )

    Write-Host "ACL for: $Path"
    Write-Host ""

    Get-Acl $Path |
    Select-Object -ExpandProperty Access |
    Sort-Object IdentityReference |
    Format-Table IdentityReference,
    FileSystemRights,
    AccessControlType,
    IsInherited,
    InheritanceFlags,
    PropagationFlags -AutoSize
}

function Set-Access {
    param(
        [string]$Path = $targetPath
    )

    $acl = Get-Acl $Path

    # Disable inheritance and remove inherited permissions
    $acl.SetAccessRuleProtection($true, $false)

    # Remove all existing explicit permissions
    foreach ($rule in @($acl.Access)) {
        $null = $acl.RemoveAccessRule($rule)
        $null = $acl.RemoveAccessRuleAll($rule)
    }

    # Administrators - Full Control
    $adminRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "BUILTIN\Administrators",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    # SYSTEM - Full Control
    $systemRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "NT AUTHORITY\SYSTEM",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    $acl.AddAccessRule($adminRule)
    $acl.AddAccessRule($systemRule)

    Set-Acl -Path $Path -AclObject $acl

    Write-Host ""
    Write-Host "Folder secured."
}

Write-Host "=== BEFORE ==="
Get-Access

Write-Host ""
Set-Access

Write-Host ""
Write-Host "=== AFTER ==="
Get-Access