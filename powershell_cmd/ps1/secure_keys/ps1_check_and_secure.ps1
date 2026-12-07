# Version: 1.4
# Logs timestamp and hostname, inspects folder ACLs before and after locking access to Administrators and Local System.

# best to run it on subfolder before it is used.
$targetPath = "C:\ssl_test2\ssl\2026"

$DateTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$HostName = $env:COMPUTERNAME

Write-Host ""
Write-Host "$DateTime $HostName"
Write-Host ""

# Inspects current access rules on the target folder
function Get-Access {
    param (
        [string]$Path = $targetPath
    )

    # Read current ACL and display explicit/inherited access rules
    $acl = Get-Acl -Path $Path
    $acl.Access | Format-Table -Property IdentityReference, FileSystemRights, AccessControlType, IsInherited, InheritanceFlags, PropagationFlags -AutoSize
    Write-Host "Get access done."
}

# Disables inheritance, drops inherited rules, sets explicit rules, and applies the ACL
function Remove-Permissions {
    param (
        [string]$Path = $targetPath
    )

    # Read fresh ACL before modifying so the function is self-contained
    $acl = Get-Acl -Path $Path

    # Disable inheritance ($true) and drop inherited rules ($false)
    $acl.SetAccessRuleProtection($true, $false)

    # Add explicit rules so administrators and Local System retain access
    $adminRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "BUILTIN\Administrators",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )
    $systemRule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "NT AUTHORITY\SYSTEM",
        "FullControl",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    $acl.AddAccessRule($adminRule)
    $acl.AddAccessRule($systemRule)

    # Apply the updated ACL to the target folder path
    Set-Acl -Path $Path -AclObject $acl
    Write-Host "Removed access done."
}

# Run before, apply lockdown, then verify resulting ACL
Get-Access
Remove-Permissions
