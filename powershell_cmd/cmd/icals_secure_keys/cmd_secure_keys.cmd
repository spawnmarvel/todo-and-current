
:: v.1.0


:: Test with RabbitMQ on localhost, service was running as local system:

:: You can just remove all users from C:\op\ssl except:
:: 1. Disable inheritance on C:\op\ssl > Convert inherited permissions into explicit permissions on this object > Remove the entries you do not want—is clean and safe.
:: 2. Keep SYSTEM
:: 3. Keep Administrators (HOSTNAME\Administrators)
:: 4. I restarted rabbitmq and it runs fine like this
:: From an NTFS permissions perspective, that is a good configuration for protecting the directory that stores your private key files
:: 
:: If you create a 2027 folder (such as C:\op\ssl\2027) inside C:\op\ssl, 
:: it automatically inherits the SYSTEM and Administrators FullControl rules (ContainerInherit,ObjectInherit) 
:: and keeps Authenticated Users and Users out.

:: Commands if you must
:: Run all commands from an elevated Command Prompt (Run as Administrator).

:: Backup ACL
icacls "C:\op\ssl" /save C:\op\ssl_acl_backup.txt /T

:: If you ever needed to restore it:
icacls "C:\op" /restore C:\op\ssl_acl_backup.txt

:: Secure folder and files steps
:: Check current permissions
icacls "C:\op\ssl"


C:\op\ssl NT AUTHORITY\Authenticated Users:(I)(M)
NT AUTHORITY\Authenticated Users:(I)(OI)(CI)(IO)(M)
NT AUTHORITY\SYSTEM:(I)(OI)(CI)(F)
BUILTIN\Administrators:(I)(OI)(CI)(F)
BUILTIN\Users:(I)(OI)(CI)(RX)

Successfully processed 1 files; Failed processing 0 files

:: Restrict access to:		
:: NT AUTHORITY\SYSTEM
:: BUILTIN\Administrators

:: If that's all you want, the simplest and most reliable approach is to use icacls. It is the built-in Windows tool for managing NTFS permissions.

:: The /T option recursively applies the ACL changes to all existing
:: files and subfolders under C:\op\ssl.

:: /inheritance:r disables permission inheritance by converting inherited
:: permissions into explicit permissions. The subsequent /remove:g commands
:: remove the unwanted explicit permissions.

:: Disable inheritance
icacls "C:\op\ssl" /inheritance:r /T

:: Remove unwanted permissions
icacls "C:\op\ssl" /remove:g "Users" "Authenticated Users" /T

:: Grant Full Control to SYSTEM and Administrators
icacls "C:\op\ssl" /grant:r "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" /T



:: Verify the resulting permissions
icacls "C:\op\ssl"

:: Expected result:
:: - NT AUTHORITY\SYSTEM has Full Control.
:: - BUILTIN\Administrators has Full Control.

:: - C:\op\ssl will grant access only to SYSTEM and BUILTIN\Administrators.

:: Notes:
:: - Existing folders such as 2024, 2025, and 2026 will be updated because of /T.
:: - Any new folders created under C:\op\ssl will automatically inherit the same permissions.

:: Application notes:
:: - IIS uses certificates imported into the Windows Certificate Store.
::   The original .pfx file is not used after import.
::
:: - RabbitMQ reads certificate and private key files directly.
::   Running the RabbitMQ service as NT AUTHORITY\SYSTEM provides the
::   required access.
::
:: - If another application uses a dedicated service account to read
::   certificate or private key files, grant that account the minimum
::   required permissions before removing access for other users.