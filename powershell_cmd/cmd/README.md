# CMD quick guide

# Table of Contents all headers

- [CMD quick guide](#cmd-quick-guide)
- [Table of Contents all headers](#table-of-contents-all-headers)
  - [Commands](#commands)
  - [robocopy file structure or all files and folders](#robocopy-file-structure-or-all-files-and-folders)
    - [robocopy error](#robocopy-error)
  - [robocopy revert all MIR](#robocopy-revert-all-mir)
    - [Reg service / sc create](#reg-service--sc-create)

## Commands



## robocopy file structure or all files and folders

```cmd

robocopy src dest /e

REM This is a standard comment
REM Robocopy (just file structure)

robocopy C:\tmp C:\temp2 /e /xf *


REM Robocopy (files and folders)
robocopy C:\ProgramData\BTech\B1PE\Files\Templates \\s789weVWMYMWBYBW.file.core.windows.net\B1PE-production\Files\Templates /e

REM Robocopy (files and folders, security and log file)
Robocopy "c:\Program Files (x86)\folder\folder2" "c:\Program Files (x86)\folder\folder2" /e /r:1 /w:5 /sec /secfix /timfix /log:"c:\Program Files (x86)\folder\folder2\robo_log.log" /np


```

* /e, Copies subdirectories. This option automatically includes empty directories.
* /secfix, Fixes file security on all files, even skipped ones.
* /timefix, Fixes file times on all files, even skipped ones.

Some other examples

```cmd
REM copy all .docx
robocopy c:\Users\lima\Downloads c:\Users\lima\Desktop\temporary_docs "*.docx"

REM remove a file (if you got more then you needed) if you are in folder
del PLA-0003661835.docx

REM rename a file
ren .\5621004-A-FE-0001.docx .\_temp_5621004-A-FE-0001.docx
```


https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy

### robocopy error

$${\color{orange}This \ is \ important}$$

```log
The computer you are signing into is protected by an authentication firewall. The specified account is not allowed to authenticate to the computer.
```

Go to this pc

* map network drive
* Choose drive letter that is not mapped, example we take M
* Folder \\IP\DISKNAME$ for remote server

Add
* Reconnect at sign in
* Connect using different credentials

Now log in and you should have access
* Domain\username

Check it in windows explorer

Example robocopy now,  source is remote M mapped, destination is local D
```cmd
robocopy M:\my_folder D:\myfolder  /e /xf *
```

## robocopy revert all MIR


```cmd
REM Example revert files
REM Assuming you have already copied the new files and folders, then the st account has the new content:

c:\temp3\stacc1>dir
file1.txt
file2.txt
file3.txt
file4.txt
folder1
folder2

REM And the server that is not upgraded yet has the old content

c:\temp3\dir1>dir
file1.txt
file2.txt
file3.txt
folder1

robocopy dir1 stacc1 /MIR

# And you are back
c:\temp3\stacc1>dir
file1.txt
file2.txt
file3.txt
folder1

```

Then you can copy from old and not updated server

* /MIR (mirror) is equivalent to /E /PURGE:- Copies all files and subdirectories, including empty ones.
* Deletes files and directories in the destination that no longer exist in the source.
### Reg service / sc create


```cmd
sc create "MyService" binPath= "C:\path\to\your\executable.exe"

sc delete "MyService"
```