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

Assume c:\temp3\dir1> has old files/folders and some equal files/folders, assume c:\temp3\stacc1> has equal files/folders and new files/folders


Test first, Assuming your current directory is C:\temp3, you can run:


```cmd

robocopy dir1 stacc1 /MIR /L

```

This output indicates that, if you remove /L and run the command, Robocopy will delete the extra items but will not copy any files.
Specifically:

```console

-------------------------------------------------------------------------------
   ROBOCOPY     ::     Robust File Copy for Windows
-------------------------------------------------------------------------------

  Started : torsdag 3. desember 2026 14:18:29
   Source : c:\temp3\dir1\
     Dest : c:\temp3\stacc1\

    Files : *.*

  Options : *.* /L /S /E /DCOPY:DA /COPY:DAT /PURGE /MIR /R:1000000 /W:30

------------------------------------------------------------------------------

                           3    c:\temp3\dir1\
        *EXTRA Dir        -1    c:\temp3\stacc1\folder1 - Copy\
          *EXTRA File                  0        file3 - Copy (2).txt
          *EXTRA File                  0        file3 - Copy.txt
                           0    c:\temp3\dir1\folder1\

------------------------------------------------------------------------------

               Total    Copied   Skipped  Mismatch    FAILED    Extras
    Dirs :         2         0         2         0         0         1
   Files :         3         0         3         0         0         2
   Bytes :         0         0         0         0         0         0
   Times :   0:00:00   0:00:00                       0:00:00   0:00:00
   Ended : torsdag 3. desember 2026 14:18:29

```



Here is the run example:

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


Result


```console
-------------------------------------------------------------------------------
   ROBOCOPY     ::     Robust File Copy for Windows
-------------------------------------------------------------------------------

  Started : torsdag 3. desember 2026 14:21:02
   Source : c:\temp3\dir1\
     Dest : c:\temp3\stacc1\

    Files : *.*

  Options : *.* /S /E /DCOPY:DA /COPY:DAT /PURGE /MIR /R:1000000 /W:30

------------------------------------------------------------------------------

                           3    c:\temp3\dir1\
        *EXTRA Dir        -1    c:\temp3\stacc1\folder1 - Copy\
          *EXTRA File                  0        file3 - Copy (2).txt
          *EXTRA File                  0        file3 - Copy.txt
                           0    c:\temp3\dir1\folder1\

------------------------------------------------------------------------------

               Total    Copied   Skipped  Mismatch    FAILED    Extras
    Dirs :         2         0         2         0         0         1
   Files :         3         0         3         0         0         2
   Bytes :         0         0         0         0         0         0
   Times :   0:00:00   0:00:00                       0:00:00   0:00:00
   Ended : torsdag 3. desember 2026 14:21:02

```

### Reg service / sc create


```cmd
sc create "MyService" binPath= "C:\path\to\your\executable.exe"

sc delete "MyService"
```