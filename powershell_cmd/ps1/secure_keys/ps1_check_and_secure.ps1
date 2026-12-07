# Version: 1.5
# Secure a folder for private keys.
# - Logs timestamp and hostname
# - Displays ACL before and after
# - Removes inherited and explicit permissions
# - Grants access only to Administrators and SYSTEM
# - Sets owner to BUILTIN\Administrators
# - Applies recursively to existing files and folders

$targetPath = "C:\ssl_test2\ssl\2026"

if (!(Test-Path -LiteralPath $targetPath)) {
    throw "Folder not found: $targetPath"
}

$DateTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$HostName = $env:COMPUTERNAME

Write-Host ""
Write-Host "$DateTime $HostName"
Write-Host ""

function Get-Access {
    param (
        [string]$Path = $targetPath
    )

    Write-Host "ACL for: $Path"
    Write-Host ""

    $acl = Get-Acl -Path $Path

    $acl.Access |
    Sort-Object IdentityReference |
    Format-Table IdentityReference,
    FileSystemRights,
    AccessControlType,
    IsInherited,
    InheritanceFlags,
    PropagationFlags -AutoSize
}

function Secure-Folder {
    param (
        [string]$Path = $targetPath
    )

    $acl = Get-Acl -Path $Path

    # Disable inheritance and remove inherited permissions
    $acl.SetAccessRuleProtection($true, $false)

    # Remove all existing explicit access rules
    foreach ($rule in @($acl.Access)) {
        $null = $acl.RemoveAccessRuleAll($rule)
    }

    # Set owner to Administrators
    $admins = New-Object System.Security.Principal.NTAccount("BUILTIN", "Administrators")
    $acl.SetOwner($admins)

    # Administrators Full Control
    $adminRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "BUILTIN\Administrators",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    # Local System Full Control
    $systemRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "NT AUTHORITY\SYSTEM",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    # Replace matching rules (avoids duplicates)
    $acl.SetAccessRule($adminRule)
    $acl.SetAccessRule($systemRule)

    # Apply to the target folder
    Set-Acl -Path $Path -AclObject $acl

    # Apply the same ACL recursively
    Get-ChildItem -LiteralPath $Path -Recurse -Force |
    ForEach-Object {
        try {
            Set-Acl -Path $_.FullName -AclObject $acl
        }
        catch {
            Write-Warning "Failed to update ACL: $($_.FullName)"
        }
    }

    Write-Host ""
    Write-Host "Folder permissions secured."
}

Write-Host "=== BEFORE ==="
Get-Access

Write-Host ""
# run after you have verified
# Secure-Folder

Write-Host ""
Write-Host "=== AFTER ==="
Get-Access