# Bash Quick Guide and examples

> A comprehensive reference for Linux/Bash fundamentals, commands, and scripting.

---

<!-- TOC -->
## Table of Contents

- [Bash Quick Guide and examples](#bash-quick-guide-and-examples)
  - [Table of Contents](#table-of-contents)
  - [Learn bash always google](#learn-bash-always-google)
  - [set -euo pipefail](#set--euo-pipefail)
  - [Muliple ssh sessions or new tab at ubuntu](#muliple-ssh-sessions-or-new-tab-at-ubuntu)
  - [The ubuntu \& linux os mental map (windows users)](#the-ubuntu--linux-os-mental-map-windows-users)
  - [Linux Philosophy](#linux-philosophy)
  - [Man Pages](#man-pages)
  - [Python \& PowerShell vs Bash](#python--powershell-vs-bash)
    - [The 3 Core Differences](#the-3-core-differences)
    - [1. Everything is a String](#1-everything-is-a-string)
    - [2. The "Process" Model](#2-the-process-model)
    - [3. Error Handling](#3-error-handling)
  - [Bash Strict Mode](#bash-strict-mode)
  - [Quick Reference Cards](#quick-reference-cards)
  - [Basic Commands](#basic-commands)
    - [File \& Directory Operations](#file--directory-operations)
  - [Text Processing](#text-processing)
    - [grep - Pattern Matching](#grep---pattern-matching)
    - [find - Search any object, not just files](#find---search-any-object-not-just-files)
    - [awk - Field Processing](#awk---field-processing)
    - [sed - Stream Editor](#sed---stream-editor)
    - [cut - Extract Fields](#cut---extract-fields)
    - [Other Utilities](#other-utilities)
  - [System Monitoring](#system-monitoring)
    - [Process Management](#process-management)
    - [Disk \& Memory](#disk--memory)
  - [Networking](#networking)
    - [Connectivity](#connectivity)
    - [File Transfer](#file-transfer)
    - [Network Info](#network-info)
    - [Firewall (UFW)](#firewall-ufw)
  - [File Compression](#file-compression)
    - [zip/unzip](#zipunzip)
    - [tar](#tar)
  - [File Permissions](#file-permissions)
    - [Permission Codes](#permission-codes)
    - [Commands](#commands)
    - [Permission String Format](#permission-string-format)
  - [Bash Scripting](#bash-scripting)
    - [01. Scripting Basics](#01-scripting-basics)
    - [02. Variables \& Operations](#02-variables--operations)
    - [03. Data Types \& Arrays](#03-data-types--arrays)
    - [04. Operators](#04-operators)
    - [05. Control Flow](#05-control-flow)
    - [06. Loops](#06-loops)
    - [07. Functions](#07-functions)
    - [08. Arrays](#08-arrays)
    - [09. Cron Jobs](#09-cron-jobs)
  - [Additional Resources](#additional-resources)
  - [Bash Piping](#bash-piping)
  - [Practical Examples](#practical-examples)
    - [archive.ubuntu.com](#archiveubuntucom)
    - [1. Zabbix MySql tuning single instance 2 vCPUs and 8GB of RAM](#1-zabbix-mysql-tuning-single-instance-2-vcpus-and-8gb-of-ram)
    - [2. UFW Firewall](#2-ufw-firewall)
    - [3. SCP: Windows to Linux (.deb install) offline](#3-scp-windows-to-linux-deb-install-offline)
    - [4. SCP: Linux (inet) to Linux zabbix agent2 (.deb install) offline](#4-scp-linux-inet-to-linux-zabbix-agent2-deb-install-offline)
    - [5. Update \& Upgrade / Apt Install \& Remove](#5-update--upgrade--apt-install--remove)
    - [6. Hello World Bash Script with Chmod](#6-hello-world-bash-script-with-chmod)
    - [7. /etc/hosts (Hostname Resolution)](#7-etchosts-hostname-resolution)
    - [8. SSH Key Generation](#8-ssh-key-generation)
    - [9. OpenSSL: Generate Self-Signed Certificate](#9-openssl-generate-self-signed-certificate)
    - [10. Apache SSL Setup (Ubuntu 24.04)](#10-apache-ssl-setup-ubuntu-2404)
    - [11. Debmirror (Local Package Repository)](#11-debmirror-local-package-repository)
    - [12. Mount Data Drive (fdisk) Ubuntu 24.04](#12-mount-data-drive-fdisk-ubuntu-2404)
    - [13. Install MySQL 8.4 Offline (SCP + dpkg) (it is default with 26.04)](#13-install-mysql-84-offline-scp--dpkg-it-is-default-with-2604)
    - [14. Move MySQL Data Directory](#14-move-mysql-data-directory)
    - [15. A Apt-cacher.ng](#15-a-apt-cacherng)
      - [1. Master zabbix01](#1-master-zabbix01)
      - [2. Subnode zabbix02](#2-subnode-zabbix02)
        - [2.1 Try wget zabbix proxy deb](#21-try-wget-zabbix-proxy-deb)
      - [3. View Success and Failures on zabbix01](#3-view-success-and-failures-on-zabbix01)
      - [4. Open the Web Report Page](#4-open-the-web-report-page)
      - [5. Where Cached Files Are Stored and disk usage](#5-where-cached-files-are-stored-and-disk-usage)
    - [15. B Install zabbix proxy offline](#15-b-install-zabbix-proxy-offline)
    - [15. C Install zabbix-agent2 on zabbix proxy offline](#15-c-install-zabbix-agent2-on-zabbix-proxy-offline)
    - [16. mv vs cp for 2 services and 1 cert (grafana and loki)](#16-mv-vs-cp-for-2-services-and-1-cert-grafana-and-loki)
    - [17 systemd-timesync or chrony ?](#17-systemd-timesync-or-chrony-)
  - [Troubleshooting](#troubleshooting)
    - [Disk, Big Files, and Journalctl](#disk-big-files-and-journalctl)
    - [Production Server Down](#production-server-down)
    - [Zabbix Troubleshooting](#zabbix-troubleshooting)
    - [/dev/null](#devnull)
    - [SSH Error: Max Authentication Attempts](#ssh-error-max-authentication-attempts)
  - [Linux Concepts](#linux-concepts)
    - [Loadable Kernel Module](#loadable-kernel-module)
  - [Linux Filesystem Abstractions](#linux-filesystem-abstractions)
  - [Sys Admin Drill](#sys-admin-drill)
  - [The Linux House](#the-linux-house)
<!-- /TOC -->

---


## Learn bash always google

![learn bash2](https://github.com/spawnmarvel/todo-and-current/blob/main/bash/images__and_pdf/learn_bash2.jpg)


## set -euo pipefail

set -euo pipefail is a common Bash command placed at the top of shell scripts to enable "strict mode," causing the script to fail fast and loudly when an error occurs rather than continuing with broken state.

https://medium.com/@betashorts1998/understanding-bash-pipelines-and-set-o-pipefail-ba7e06ffb684

## Muliple ssh sessions or new tab at ubuntu

One shell is not enough when looking at paths, tail logs, edit files etc.

Press the new tab and make a new ssh session or press new tab at ubuntu desktop.

![multiple sessions](https://github.com/spawnmarvel/todo-and-current/blob/main/bash/images__and_pdf/multiple_sessions.png)


## The ubuntu & linux os mental map (windows users)

![ubuntu & linux os mental map (windows users)](https://github.com/spawnmarvel/todo-and-current/blob/main/images/ubuntu_windows_map.jpg)

## Linux Philosophy

In Linux, the **"everything is a file"** philosophy means that nearly all system resources—hardware devices, processes, directories, and network sockets—are represented as data streams within the file system.

---

## Man Pages

```bash
# View manual for a specific command
man cp
man grep
man awk

# Search man pages by keyword (equivalent to apropos)
man -k copy
man -k security
man -k file
man -k text
man -k network
```

---

## Python & PowerShell vs Bash

### The 3 Core Differences

| Aspect             | Python/PowerShell                             | Bash                               |
| ------------------ | --------------------------------------------- | ---------------------------------- |
| **Data Model**     | Native objects (dictionaries, lists, objects) | Everything is text streams         |
| **Execution**      | Script stays in memory, manages state         | Each command creates a new process |
| **Error Handling** | try...except / Try...Catch                    | Silent failures by default         |

### 1. Everything is a String

- **Python/PowerShell**: Handle complex data structures natively, pass objects between functions
- **Bash**: Everything is text. Process data using `grep`, `sed`, `awk`, or `cut`

> **Analogy**: In Python, you have a `User` object with `.name`. In Bash, you have a line of text you must slice with regex.

### 2. The "Process" Model

- **Python**: Script stays in memory, manages its own state
- **Bash**: Each command creates a new process (sub-shell or fork). Variable scope and file descriptors feel more fragile.

### 3. Error Handling

- **Python**: Uses `try...except` blocks
- **PowerShell**: Uses `Try...Catch` and `ErrorActionPreference`
- **Bash**: By default, continues on failure — the #1 trap for beginners!

![bash_table](https://github.com/spawnmarvel/todo-and-current/blob/main/images/bash_table.png)

---

## Bash Strict Mode

> ⚠️ **Pro-Tip**: Always add this at the top of your scripts!

```bash
#!/bin/bash
set -euo pipefail
# -e: Exit immediately if a command exits with non-zero status
# -u: Treat unset variables as an error
# -o pipefail: Catch errors in piped commands
```

---

## Quick Reference Cards

![Quick 1](https://github.com/spawnmarvel/linux-and-azure/blob/main/images/page1.jpg)

![Quick 2](https://github.com/spawnmarvel/linux-and-azure/blob/main/images/page2.jpg)

> 📄 [Download PDF Reference](https://github.com/spawnmarvel/quickguides/blob/main/bash/bash.quickref.pdf)

---

## Basic Commands

### File & Directory Operations

| Command        | Description                           |
| -------------- | ------------------------------------- |
| `ls`           | List directory contents               |
| `ls -a`        | List hidden files                     |
| `ls *pattern*` | List files matching pattern           |
| `cd`           | Change directory                      |
| `pwd`          | Print working directory               |
| `echo`         | Display text                          |
| `cat`          | Concatenate and display files         |
| `cp`           | Copy files/directories                |
| `mv`           | Move or rename files                  |
| `rm`           | Delete files                          |
| `rm -r`        | Delete directory recursively          |
| `touch`        | Create empty file or update timestamp |
| `mkdir`        | Create directory                      |

```bash
# Example
ls -la
ls *apt-main*          # returns apt-maintenance-2026-01-31.log
rm -r zabbix_agent2.d/ # remove folder recursively
```

---

## Text Processing

### grep - Pattern Matching

```bash
# Basic usage
grep '"'"'pattern'"'"' filename

sudo grep 'Value*' /etc/zabbix/zabbix_server.conf
sudo grep -r "error" /var/log/              # search recu for error

grep -i '"'"'search_term'"'"' file.txt      # Case insensitive
grep -r '"'"'search_term'"'"' /path         # Recursive search
grep -v '"'"'search_term'"'"' file.txt      # Invert match

# Regex patterns
grep -i '"'"'error'"'"' syslog              # Contains "error"
grep -i '"'"'heartbeat.*error'"'"' syslog   # "heartbeat" then anything then "error"
```
### find - Search any object, not just files

```bash
sudo find /etc/ -name "*.conf"                   # Find all .conf

sudo find /var/log -size +100M                   # Larger than 100MB

sudo find /etc -mtime -1                         # Modified in the last 24 hours 

sudo sudo find /var/log -cmin -10                # Changed in the last 10 minutes
```
### awk - Field Processing

```bash
# -F: Field separator, -v: Variable
awk -F";" '"'"'{print $1}'"'"' data.txt     # Print 1st field (semicolon-delimited)
awk -F";" -v var="Name:" '"'"'{print var, $2}'"'"' data.txt
awk -F";" '"'"'{sum += $3} END {print sum}'"'"' data.txt  # Sum column 3
```

### sed - Stream Editor

```bash
# sed '"'"'s/old/new/'"'"' filename
sed '"'"'s/espen/jim/'"'"' data.txt         # Replace first occurrence
sed -i '"'"'s/espen/jim/g'"'"' data.txt     # Replace all (in-place)
sed '"'"'s/old/new/'"'"' file > newfile     # Redirect output
```

### cut - Extract Fields

```bash
cut -f1 -d'"'"';'"'"' data.txt              # First field
cut -f1-2 -d'"'"';'"'"' data.txt            # Fields 1-2
```

### Other Utilities

```bash
sort file.txt                       # Sort lines
tail -f /var/log/syslog             # Follow log
tail -n 2 /var/log/syslog           # Last 2 lines
head -n 10 /var/log/syslog          # First 10 lines
diff file1.txt file2.txt            # Compare files
```

---

## System Monitoring

### Process Management

```bash
ps -e                               # Show all processes
ps -ef                              # Detailed output
ps -u username                      # Processes for specific user
ps -u zabbix                        # Example: zabbix user processes

top -d 5                            # Update every 5 seconds
top -p 1010                         # Monitor specific PID
top -u zabbix                       # User-specific processes

kill -9 1234                        # Force kill process
kill -l                             # List all signals
```

### Disk & Memory

```bash
df -h                               # Disk usage (human-readable)
df -h /datadrive                    # Specific mount point

du -h                               # File space usage
du -h --max-depth=1                 # Summary per directory

free -h                             # Memory usage
free -h -s 5                        # Update every 5 seconds

uptime                              # System uptime
```

---

## Networking

### Connectivity

```bash
ping hostname                       # Test connectivity
ping 10.70.1.43                     # IP address ping


# Edit /etc/hosts for hostname resolution
sudo nano /etc/hosts
# Add: 10.70.1.43  e1-x-mysql01

# port check example
nc -zv 192.168.3.7 3100
# Connection to 192.168.3.7 3100 port [tcp/*] succeeded!
```

### File Transfer

```bash

# A "HEAD" request asks the server for the headers only (metadata like file size, server type, and status codes) 
# but tells it not to send the actual file body.
# curl - just check 
curl -I https://apt.grafana.com/gpg.key
# HTTP/1.1 200 OK: Everything is perfect. You can reach the site and the file exists.

# curl - download files
curl -O https://example.com/file    # Save with original name
curl -L https://example.com         # Follow redirects
curl -I https://example.com         # Fetch headers only


# wget - non-interactive downloader
wget https://example.com/file

# scp - secure copy
scp file.txt user@host:/path/

# rsync - efficient sync (only transfers changes)
rsync -avz source/ destination/
rsync -avz localdir user@host:/path/
```

### Network Info

```bash
ip addr                             # Show interfaces
ip a                                # Short form
hostname -I                         # Get IP address
netstat                             # Show all open ports
ss -tulpn                           # tcp, udp, listen, process, numeric
```

### Firewall (UFW)

> See [UFW Firewall Guide](https://github.com/spawnmarvel/linux-and-azure/tree/main/ufw-firewall)
> Or scroll down to practical examples
---

## File Compression

### zip/unzip

```bash
# Install if needed
sudo apt install zip

# Compress
zip test.zip file1.txt file2.txt
zip -r archive.zip directory/

# Extract
unzip test.zip
unzip archive.zip -d /target/dir/
```

### tar

```bash
# Create archive
tar -cvf archive.tar file1.txt file2.txt
tar -cvzf archive.tar.gz directory/    # With gzip compression

# List contents
tar -tvf archive.tar

# Extract
tar -xvf archive.tar
tar -xvzf archive.tar.gz
```

---

## File Permissions

### Permission Codes

| Code | Permission             |
| ---- | ---------------------- |
| `0`  | No permission          |
| `1`  | Execute                |
| `2`  | Write                  |
| `3`  | Write + Execute        |
| `4`  | Read                   |
| `5`  | Read + Execute         |
| `6`  | Read + Write           |
| `7`  | Read + Write + Execute |

> **Example**: `755` = owner can rwx, group/others can rx

### Commands

```bash
# View permissions
ls -l file.txt
ls -ld directory/
stat file.txt               # Numeric format

# example
stat inventory/hosts_azure.ini
File: inventory/hosts_azure.ini
Size: 1096            Blocks: 8          IO Block: 4096   regular file
Device: 8,1     Inode: 502157      Links: 1
Access: (0664/-rw-rw-r--)  Uid: ( 1000/azureuser)   Gid: ( 1000/azureuser)

# (0664/-rw-rw-r--) shows the numeric permissions (0664), meaning the owner (azureuser) and group (azureuser) 
# have read and write (rw-) access, and others have read-only (r--) access.

# Why 0664 Is a Problem for Private Keys
# For private keys (such as SSH private keys, TLS/X.509 .key files, or Ansible private key files), use 0600 (-rw-------), or 0400 (-r--------) if you want read-only access for the owner:

# example Access: (0600/-rw-------)  Uid: (    0/    root)   Gid: (    0/    root) is good


# Change permissions
chmod 755 script.sh                 # Numeric
chmod +x script.sh                  # Add execute
chmod -R 755 directory/             # Recursive

# Example: chmod 755 demo.sh
# user has full (rwx), group and others have read and execute (r-x)
chmod 755 demo.sh

# Change owner
sudo chown user:group file.txt

# Change group
sudo chgrp groupname file.txt

# Add user to group
sudo usermod -aG groupname username
```

### Permission String Format

```
- rw- r-- r--
| |  |  |
| |  |  +-- Others (read)
| |  +----- Group (read)
| +-------- Owner (read/write)
+---------- File type (- = file, d = directory)
```

---

## Bash Scripting

### 01. Scripting Basics

```bash
#!/bin/bash
# Comment
echo "Hello, World"

# Multiple commands on one line
echo "first"; echo "second"

# Make executable and run
chmod +x script.sh
./script.sh
```

### 02. Variables & Operations

```bash
# Variable assignment
name="John"
number=42

# Command substitution
current_dir=$(pwd)
echo $current_dir

# Environment variables
echo "PATH: $PATH"

# Arithmetic
sum=$((10 + 5))
echo "Sum: $sum"
```

### 03. Data Types & Arrays

```bash
# Strings
greeting="Hello"
name="World"
echo "$greeting, $name"

# Numbers
num1=5
num2=2
echo "Sum: $((num1 + num2))"

# Array (indexed)
fruits=("apple" "banana" "cherry")
echo ${fruits[0]}           # First element
echo ${fruits[@]}           # All elements

# Associative array (requires Bash 4+)
declare -A user
user[name]="John"
user[age]="30"
echo ${user[name]}
```

### 04. Operators

```bash
# Numeric comparison
[ $a -eq $b ]   # Equal
[ $a -ne $b ]   # Not equal
[ $a -lt $b ]   # Less than
[ $a -le $b ]   # Less or equal
[ $a -gt $b ]   # Greater than
[ $a -ge $b ]   # Greater or equal

# String comparison
[ "$a" = "$b" ]         # Equal
[ "$a" != "$b" ]        # Not equal
[ -z "$a" ]             # Empty string

# File tests
[ -e file ]             # Exists
[ -d dir ]              # Is directory
[ -f file ]             # Is regular file
[ -s file ]             # Not empty

# Logical operators
[ $a -gt 5 ] && [ $a -lt 10 ]
[ $a -gt 5 ] || [ $a -eq 0 ]
```

### 05. Control Flow

```bash
# if/elif/else
if [ $a -gt 10 ]; then
    echo "Greater than 10"
elif [ $a -eq 10 ]; then
    echo "Equal to 10"
else
    echo "Less than 10"
fi

# case statement
case $variable in
    value1)
        echo "Case 1"
        ;;
    value2)
        echo "Case 2"
        ;;
    *)
        echo "Default"
        ;;
esac
```

### 06. Loops

```bash
# For loop
for i in {1..5}; do
    echo "Iteration $i"
done

# For loop with array
for item in "${array[@]}"; do
    echo $item
done

# While loop
count=1
while [ $count -le 5 ]; do
    echo "Count: $count"
    ((count++))
done

# Until loop
count=1
until [ $count -gt 5 ]; do
    echo "Count: $count"
    ((count++))
done

# Break and continue
for i in {1..5}; do
    if [ $i -eq 3 ]; then
        continue    # Skip iteration
    fi
    echo $i
    if [ $i -eq 4 ]; then
        break       # Exit loop
    fi
done
```

### 07. Functions

```bash
# Basic function
my_function() {
    echo "Hello from function"
}
my_function

# Function with parameters
greet() {
    local name=$1
    echo "Hello, $name!"
}
greet "World"

# Function with return value
add() {
    local sum=$(($1 + $2))
    echo $sum
}
result=$(add 5 3)
echo "Result: $result"
```

### 08. Arrays

```bash
# Declare array
my_array=("val1" "val2" "val3")

# Access elements
echo ${my_array[0]}      # First element
echo ${my_array[@]}      # All elements
echo ${#my_array[@]}     # Array length

# Modify elements
my_array[1]="new_val"

# Add elements
my_array+=("val4")

# Delete element
unset my_array[1]
```

### 09. Cron Jobs

```bash
# Cron syntax: minute hour day month weekday command
# * * * * * command
# | | | | |
# | | | | +-- Day of week (0-7, 0 and 7 are Sunday)
# | | | +---- Month (1-12)
# | | +------ Day of month (1-31)
# | +-------- Hour (0-23)
# +---------- Minute (0-59)

# Examples
0 * * * * /path/to/script.sh    # Every hour
*/5 * * * * /path/to/script.sh  # Every 5 minutes
0 0 * * * /path/to/script.sh    # Daily at midnight

# View crontab
crontab -l

# Edit crontab
crontab -e

# every min 
 * * * * * /home/imsdal/log_script.sh >>/home/imsdal/logs/cron_log.log 2>&1
# save it
# >> Appends the standard output.
# 2>&1 Ensures errors (Standard Error) are also sent to the log file.
```

---

## Additional Resources

- [W3Schools Bash Tutorial](https://www.w3schools.com/bash/)
- [Bash Reference Manual](https://www.gnu.org/software/bash/manual/)

---

## Bash Piping

* A pipe is a form of redirection (transfer of standard output to some other destination)
* Pipes are unidirectional i.e., data flows from left to right through the pipeline. 

```bash
# command_1 | command_2 | command_3 | .... | command_N 

# List all files and directories and give them as input to `grep` command using piping in Linux
ls | grep test1.txt
test1.txt

# List all files and directories and give them as input to `more` commands using piping in Linux.
ls -l | more

# Sort a list of files by size (5 column) using piping in Linux
ls -l | sort -k 5

# Use sort and uniq command to sort a file and print unique values using piping in Linux
cat test1.txt 
steven ram
james bond
mika lima
steven ram

sort test1.txt | uniq 

# Use head and tail to print lines in a particular range in a file.
cat history.log | head -7 | tail -5

``` 

Tee  :electric_plug:

This command is useful when you want to see the output on the screen and save it to a file simultaneously.

```bash  
# Use cat, grep and tee command to read the particular entry from a file and store in a new file
cat test1.txt | grep "steven"
steven ram
steven ram

man tee
#  tee - read from standard input and write to standard output and files
cat test1.txt | grep "steven" | tee test2.txt
steven ram
steven ram
cat test2.txt

# You can skip the cat command and let grep read the file directly.
grep "steven" test1.txt | tee test2.txt

# -a append (not overwrite as above) 
grep "steven" test1.txt | tee -a test2.txt

# example zabbix logs look for error / failed / houskeeping
# lets pipe stuff, but first lets follow it
sudo tail -f /var/log/zabbix/zabbix_server.log 


# grep error
sudo grep "error" /var/log/zabbix/zabbix_server.log 
sudo grep "house" /var/log/zabbix/zabbix_server.log

# tee it, T-splitter
# Just as a physical T-pipe allows water to flow in one direction and then "splits" it into two different paths, 
# The tee command takes the output of a process and splits it: 
# one stream goes to your screen (standard output) 
# and the other goes into a file.
sudo grep "error" /var/log/zabbix/zabbix_server.log | tee zabbix_error.txt
sudo grep "house" /var/log/zabbix/zabbix_server.log | tee zabbix_house.txt

cat zabbix_error.txt  
cat zabbix_house.txt  

# 8.How can I redirect the output of a piped command to file in Unix or Linux?
sudo tail -f /var/log/zabbix/zabbix_server.log  > tmp_zabbix_server.log
# The Manual "Watch & Stop" (Best for Debugging)
sudo tail -f /var/log/zabbix/zabbix_server.log | tee tmp_zabbix_server.log
``` 
- https://www.geeksforgeeks.org/linux-unix/piping-in-unix-or-linux/

## Practical Examples

### archive.ubuntu.com

Example apt-cacher-ng

* https://archive.ubuntu.com/ubuntu/ubuntu/ubuntu/pool/universe/a/apt-cacher-ng/

There are tens of thousands of packages (far more than hundreds) available from archive.ubuntu.com and security.ubuntu.com, depending on which Ubuntu repository components (main, universe, multiverse, restricted) are enabled on the machine.


Whitelisting archive.ubuntu.com gives you access to the repository structure where main/, multiverse/, restricted/, and universe/ live (along with security.ubuntu.com for security updates).

* main/	2005-11-16 12:06	- Canonical-supported free and open-source software.
* multiverse/	2023-06-15 17:34	- Community-maintained free and open-source software (most additional CLI tools, servers, and utilities).
* restricted/	2022-02-21 12:39	- Proprietary drivers and firmware supported by Canonical.
* universe/	2025-05-01 18:04 - Software restricted by copyright or legal issues.

```bash
# v1.0 - Count available packages and inspect enabled repository components
apt-cache stats | grep "Total package names"
grep -rnE "^(deb|Types|Components):" /etc/apt/sources.list /etc/apt/sources.list.d/ 2>/dev/null
```





### 1. Zabbix MySql tuning single instance 2 vCPUs and 8GB of RAM

For a small environment monitoring 10 hosts, a VM with 2 vCPUs and 8GB of RAM is more than enough—in fact, it's quite comfortable.

* Zabbix and MySQL on one vm with extra data drive and 2 vCPUs and 8GB of RAM
* Zabbix is very efficient, but since both the Zabbix Server and the MySQL Database on one Ubuntu instance, 
* ... the db is what will actually eat the most resources over time.
* Max for this: 50–100 hosts on this SKU before you'd need to worry about upgrading. 
* For just 10 hosts, this VM will be "idling" most of the time.

```bash
# MySQL InnoDB Buffer Pool:
# Set this to about 4GB (50% of your RAM). This keeps the database tables in memory 
# so Zabbix doesn't have to keep hitting the 127GB OS disk you have.
Edit /etc/mysql/mysql.conf.d/mysqld.cnf: innodb_buffer_pool_size = 4G

# Zabbix Cache:
# Increase the internal Zabbix configuration cache to handle the data processing smoothly.
Edit /etc/zabbix/zabbix_server.conf: CacheSize=128M

```
Read more https://github.com/spawnmarvel/todo-and-current/blob/main/mysql/README_tuning_general_and_zabbix.md

Or go to mysql folder

### 2. UFW Firewall

```bash
# Check status
sudo ufw status
sudo ufw status verbose

# Enable/Disable
sudo ufw enable
sudo ufw disable

# Allow/Block connections
sudo ufw allow 22          # Allow SSH
sudo ufw allow 80          # Allow HTTP
sudo ufw allow 443         # Allow HTTPS
sudo ufw allow 3306        # Allow MySQL
sudo ufw allow 10050       # Allow Zabbix agent
sudo ufw allow 10051       # Allow Zabbix server

# Allow by service name
sudo ufw allow ssh
sudo ufw allow http
sudo ufw allow https

# Block connections
sudo ufw deny 8080

# Remove rules
sudo ufw delete allow 22
sudo ufw delete allow http

# Allow from specific IP
sudo ufw allow from 192.168.1.100

# Allow specific port from IP
sudo ufw allow from 192.168.1.100 to any port 22

# Reload rules
sudo ufw reload

# Reset to defaults
sudo ufw reset
```

> See [UFW Firewall Guide](https://github.com/spawnmarvel/linux-and-azure/tree/main/ufw-firewall) for more details

---

### 3. SCP: Windows to Linux (.deb install) offline

Copy a .deb package from Windows to Linux and install it. Useful for offline VMs.

```bash
# Two main CPU architectures:
# - x64 (x86_64/amd64) : Standard 64-bit Intel/AMD
# - ARM (aarch64/arm64) : Power-efficient (Raspberry Pi, AWS Graviton)

# When installing a .deb, find one with all dependencies bundled
# otherwise you must install dependencies manually
# https://octopus.com/downloads/tentacle/7.1.31#linux

# 1. Copy .deb file from Windows to Linux via SCP (uses port 22)
scp '.\Octopus Linux\tentacle_7.1.31_amd64.deb' username@ubuntu-ip:/tmp/

# 2. SSH into the Linux VM
ssh username@ubuntu-ip
cd /tmp/
ls

# 3. Copy to home directory (optional, keeps it organized)
cp /tmp/tentacle_7.1.31_amd64.deb tentacle_7.1.31_amd64.deb

# 4. Install the .deb package using dpkg
sudo dpkg -i tentacle_7.1.31_amd64.deb

# 5. Configure the Tentacle (Octopus Deploy agent)
# This script sets up the Tentacle instance with server thumbprint
/opt/octopus/tentacle/configure-tentacle.sh

# 6. Verify installation
which Tentacle                              # Find executable path
dpkg -l | grep tentacle                     # List installed tentacle packages

# --- Removal ---
# Stop the service first (prevents errors during removal)
sudo systemctl stop octopus-tentacle

# Remove methods:
sudo apt remove octopus-tentacle    # Removes binaries, keeps config files
sudo apt purge octopus-tentacle     # Removes everything (binaries + config + logs)
sudo dpkg -r octopus-tentacle       # Offline way (when apt has issues)
```

---

### 4. SCP: Linux (inet) to Linux zabbix agent2 (.deb install) offline

```bash

# on a vm with inet, download the agent you need
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix/zabbix-agent2_7.0.0-1+ubuntu24.04_amd64.deb

# copy the agent
scp zabbix-agent2_7.0.0-1+ubuntu24.04_amd64.deb username@10.68.68.50:/tmp/

# ssh
ssh username@10.68.68.50

# copy it
cp /tmp/zabbix-agent2_7.0.0-1+ubuntu24.04_amd64.deb /home/goodtech/zabbix-agent2_7.0.0-1+ubuntu24.04_amd64.deb

# install it
sudo dpkg -i zabbix-agent2_7.0.0-1+ubuntu24.04_amd64.deb

# edit conf
sudo nano /etc/zabbix/zabbix_agent2.conf

# Server=10.68.193.34
# ServerActive=10.68.193.34
# Hostname=your-host


sudo systemctl enable --now zabbix-agent2
```

### 5. Update & Upgrade / Apt Install & Remove

Basic apt commands for package management on Ubuntu.

```bash
# Update package lists from repositories
sudo apt update -y

# List packages that have updates available
sudo apt list --upgradable

# Upgrade all installed packages to latest versions
sudo apt upgrade -y

# View apt sources configuration
cd /etc/apt/
ls -lh
cat ubuntu.sources

# Install Zabbix Agent 2 (example of adding a custom repository)
# 1. Download and install Zabbix repository package
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.0+ubuntu24.04_all.deb
sudo dpkg -i zabbix-release_latest_7.0+ubuntu24.04_all.deb

# 2. Update package lists to include Zabbix packages
sudo apt update -y

# 3. Install Zabbix agent
sudo apt install zabbix-agent2
sudo apt install zabbix-agent2

# Other examples
sudo apt list --installed | grep -i 'influx*'
sudo apt search 'influxdb'
sudo apt install snmp
which snmp
sudo apt remove snmp
history
dpkg
```

---

### 6. Hello World Bash Script with Chmod

Create and run your first bash script with proper permissions.

```bash
# Create the script file
nano demo.sh

# Add shebang and content:
#!/bin/bash
echo "Hello World!"

# Check current permissions (no execute bit)
ls -l demo.sh

# Add execute permission for owner
chmod u+x demo.sh

# Or use octal notation:
# 7 = rwx (owner), 4 = r-- (group), 4 = r-- (others)
chmod 744 demo.sh

# Run the script
./demo.sh

# List all users on the system
cat /etc/passwd
```

---

### 7. /etc/hosts (Hostname Resolution)

In Ubuntu and other Linux distributions, the hosts file is located at /etc/hosts. It is a plain text file that maps IP addresses to hostnames locally, allowing you to override standard DNS lookups for testing, staging, or blocking websites.

* To override DNS on Ubuntu, you need to edit the system's local hosts file located at /etc/hosts. By default, Ubuntu checks this file for a matching hostname before sending a query out to public DNS servers.

```bash
# Check your hostname
hostname
# Output: vmchaos09

# Edit hosts file to map hostname to localhost
sudo nano /etc/hosts

# Fix slow sudo command caused by hostname not being in /etc/hosts.
# Change from:
127.0.0.1 localhost

# To (add hostname):
127.0.0.1 localhost vmchaos09
::1       localhost ip6-localhost ip6-loopback vmchaos09

# Why this works: sudo tries to look up the hostname via DNS.
# Without the mapping, it times out waiting for external DNS.
# Adding it to /etc/hosts makes resolution instant.
```
ping, ssh, etc

```bash
# Or simple fix ping, ssh and other commands to use hostname and not ip.
# works
ssh chilliman@192.168.10.212

# does not work
ssh chilliman@mira1
sudo nano /etc/hosts
``` 
hosts file

```txt
cat /etc/hosts
127.0.1.1       penguin
127.0.0.1       localhost
192.168.10.212  mira1
::1             localhost ip6-localhost ip6-loopback
ff02::1         ip6-allnodes
ff02::2         ip6-allrouters
```

---

### 8. SSH Key Generation

Set up passwordless SSH login with key-based authentication.

```bash
# Check if you already have SSH keys
cd ~/.ssh

# Generate new ED25519 key pair (recommended for modern security)
# -t ed25519 : Use ED25519 algorithm (fast, secure, small key)
ssh-keygen -t ed25519

# Or with custom name and comment:
# -C "myname" : Adds comment to help identify the key
# -f ~/.ssh/octopus_key : Custom filename
ssh-keygen -t ed25519 -C "myname" -f ~/.ssh/octopus_key

# View your public key (copy this to remote server)
cat ~/.ssh/id_ed25519.pub

# Copy key to remote server automatically
ssh-copy-id username@server-ip

# Or manually:
mkdir -p ~/.ssh
chmod 700 ~/.ssh
touch ~/.ssh/authorized_keys
nano ~/.ssh/authorized_keys
# Paste public key
```

---

### 9. OpenSSL: Generate Self-Signed Certificate

Generate a self-signed SSL/TLS certificate for HTTPS (useful for testing or internal services).

```bash
# Generate certificate and key:
# - newkey rsa:4096  : Create new 4096-bit RSA key
# - x509            : Create self-signed certificate (not a CSR)
# - sha256          : Use SHA-256 for signature
# - days 365        : Certificate valid for 1 year
# - nodes           : No DES encryption on private key (no password required)
# - out/in          : Output certificate and key files
# - subj            : Subject info (Country, State, Local, Org, OrgUnit, CommonName)
sudo openssl req -newkey rsa:4096 -x509 -sha256 -days 365 -nodes \
  -out server.crt -keyout server.key \
  -subj "/C=NO/ST=Hordaland/L=BER/O=Socrates.inc/OU=IT/CN=vm01.socrates.inc"

# Verify certificate details (subject, validity dates)
openssl x509 -noout -subject -dates -in server.crt

# View full certificate details (issuer, extensions, etc.)
openssl x509 -noout -text -in server.crt
```

---

### 10. Apache SSL Setup (Ubuntu 24.04)

Configure Apache with SSL/HTTPS using a self-signed certificate.

```bash
# v1.0.5
# Fully verified setup script for Apache SSL certificate generation and HTTPS redirection with proper execution order.

# 1. Create self-signed certificate (valid for 10 years)
# - days 3650        : 10-year validity
# - newkey rsa:2048  : 2048-bit RSA key (smaller than 4096 for faster performance)
# - nodes            : No password on key (Apache can read it on startup)
# - keyout/out       : Save to Apache's SSL directories
sudo openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
  -keyout /etc/ssl/private/zabbix-selfsigned.key \
  -out /etc/ssl/certs/zabbix-selfsigned.crt \
  -subj "/C=NO/ST=Hordaland/L=BER/O=Socrates.inc/OU=IT/CN=vm01.socrates.inc"

# 2. Set secure file permissions
sudo chmod 600 /etc/ssl/private/zabbix-selfsigned.key
sudo chmod 644 /etc/ssl/certs/zabbix-selfsigned.crt

# 3. Enable Apache SSL module, rewrite module, and default SSL virtual host
sudo a2enmod ssl
sudo a2enmod rewrite
sudo a2ensite default-ssl

# Editing sites-enabled vs sites-available:
# It is standard practice in Apache on Linux to edit the file under 
# /etc/apache2/sites-available/default-ssl.conf rather than directly editing inside sites-enabled/. 
# Editing sites-available/ ensures the base source configuration remains intact when enabling/disabling site symlinks via a2ensite

# 4. Edit SSL config to point to our certificate
sudo nano /etc/apache2/sites-available/default-ssl.conf
# Update these lines inside default-ssl.conf:
# SSLCertificateFile    /etc/ssl/certs/zabbix-selfsigned.crt
# SSLCertificateKeyFile /etc/ssl/private/zabbix-selfsigned.key

# 5. Force all HTTP traffic to redirect to HTTPS
sudo nano /etc/apache2/sites-available/000-default.conf
# Add inside <VirtualHost *:80> block:
# RewriteEngine On
# RewriteCond %{HTTPS} off
# RewriteRule ^(.*)$ https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]

# 6. Test configuration syntax and restart Apache service
sudo apachectl configtest
sudo systemctl restart apache2
```

---

### 11. Debmirror (Local Package Repository)

Debmirror creates a local mirror of Ubuntu repositories. Useful for offline/air-gapped environments where VMs can't access the internet.

```bash
# Update package lists
sudo apt update

# Install debmirror - tool to sync package repositories
sudo apt install debmirror

# Install Apache to serve the mirrored packages via HTTP
sudo apt install apache2

# Install gnupg - required for GPG key verification on the client
sudo apt install gnupg

# Enable Apache to start automatically on boot
sudo systemctl enable apache2

# Check Apache status
sudo systemctl status apache2
```

> Learn more: [Azure Extra Linux VM Mirror](https://github.com/spawnmarvel/linux-and-azure/tree/main/azure-extra-linux-vm-mirror)

---

### 12. Mount Data Drive (fdisk) Ubuntu 24.04

Partition, format, and mount a raw disk (e.g., /dev/sda) to store data like MySQL databases.

```bash
# Find the disk (look for one without a mount point - it's unused)
lsblk -o NAME,HCTL,SIZE,MOUNTPOINT | grep -i "sd"
# sda
# sdb

# Create partition with fdisk
sudo fdisk /dev/sda
# Commands:
#   g   - Create new GPT partition table
#   n   - Create new partition (press Enter for defaults)
#   w   - Write changes and exit

# type g, n,partion number press enter, first sector press enter, last sector press enter and on command press w
# Created a new partition 1 of type 'Linux filesystem' and of size 50 GiB.

# 1 Type g: This creates the empty GPT partition table.
# 2 Type n: To create a new partition.
## Partition number: Press Enter (defaults to 1).
## First sector: Press Enter (defaults to the start of the disk).
## Last sector: Press Enter (defaults to using the whole 50 GiB).
## Type w: This is the most important part—it writes the changes to the disk and exits.

# check it
lsblk -o NAME,HCTL,SIZE,MOUNTPOINT | grep -i "sd"

# Format the partition with ext4 filesystem
sudo mkfs.ext4 /dev/sda1

# Create mount point directory and mount the partition
sudo mkdir -p /datadrive
sudo mount /dev/sda1 /datadrive

# Make mount permanent (survives reboot) using fstab
# Get the unique UUID of the partition
sudo blkid /dev/sda1

# Add to /etc/fstab so it mounts automatically on boot
# Format: UUID=<uuid> <mountpoint> <filesystem> <options> <dump> <fsck>
sudo nano /etc/fstab
# Add: UUID=your-uuid-here /datadrive ext4 defaults,nofail 0 2

# Before you close the terminal, you should always verify that your fstab entry is typo-free.
sudo mount -a
# no output

# Set ownership to current user (so you can write without sudo)
sudo chown $USER:$USER /datadrive

# Verify the mount
lsblk -o NAME,SIZE,MOUNTPOINT | grep "sd"

dh -h /datadrive
```

---

### 13. Install MySQL 8.4 Offline (SCP + dpkg) (it is default with 26.04)

Install MySQL on an offline VM by copying packages via SCP. Useful when the VM has no internet access.

```bash
# 1. Download on Host (with internet)
# Download MySQL bundle (contains server, client, etc.)
wget https://dev.mysql.com/get/Downloads/MySQL-8.4/mysql-server_8.4.0-1ubuntu24.04_amd64.deb-bundle.tar

# Download dependency (libmecab2 is required for MySQL full-text search)
wget http://archive.ubuntu.com/ubuntu/pool/main/m/mecab/libmecab2_0.996-14build9_amd64.deb

# 2. Transfer via SCP to the offline VM, scp works in powershell also
scp mysql-server_8.4.0-1ubuntu24.04_amd64.deb-bundle.tar username@vm-ip:/tmp/
scp libmecab2_0.996-14build9_amd64.deb username@vm-ip:/tmp/

# 3. Extract and install
cd /tmp

# Extract the bundle (contains multiple .deb files)
tar -xvf mysql-server_8.4.0-1ubuntu24.04_amd64.deb-bundle.tar

# Remove unnecessary packages to save space:
# - Test suites: not needed in production
rm -f mysql-community-test*.deb mysql-testsuite*.deb

# - Debug versions: contain debugging symbols, not needed
rm -f mysql-community-server-debug*.deb mysql-community-test-debug*.deb

# Install dependency first (required by MySQL)
sudo dpkg -i libmecab2_*.deb

# Install all MySQL packages at once (dpkg resolves internal dependencies)
sudo dpkg -i mysql-*.deb
# Add a root password
sudo mysql -u root -p
Enter password:
# Welcome to the MySQL monitor.  Commands end with ; or \g.

# This is optional, since we already are in
# 4. Set root password (use caching_sha2_password for secure authentication)
sudo mysql
ALTER USER 'root'@'localhost' IDENTIFIED WITH caching_sha2_password BY 'admin4561';
FLUSH PRIVILEGES;

# This is good practice
# Create a regular user for daily work (don't use root for everything)
CREATE USER 'johnwick'@'%' IDENTIFIED BY 'YourUserPassword123!';
GRANT ALL PRIVILEGES ON *.* TO 'johnwick'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;

# 5. Secure installation (removes test DB, anonymous users, etc.)
sudo mysql_secure_installation
# n, n, y, y, y, y

# 6. Allow remote access (change bind-address from 127.0.0.1 to 0.0.0.0)
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf
# If it exists, change it. If it doesn't exist, scroll to the bottom of the [mysqld] section and add:
# Change: bind-address = 0.0.0.0

# Restart MySQL and verify it's listening on all interfaces
sudo systemctl restart mysql
sudo netstat -plnt | grep 3306

# check it
sudo service mysql status
# ● mysql.service - MySQL Community Server
#     Loaded: loaded (/usr/lib/systemd/system/mysql.service; enabled; preset: enabled)
```

> Learn more: [MySQL README](../mysql/README.md)

---



### 14. Move MySQL Data Directory

Move MySQL's default data directory (/var/lib/mysql) to a mounted data drive.

```bash
# Check current data directory location
mysql -u root -p -e "SELECT @@datadir"

# Stop MySQL before making changes
sudo systemctl stop mysql

# Create new directory on the data drive
sudo mkdir -p /datadrive/mysql

# Set ownership to mysql user and group (required for MySQL to access)
sudo chown mysql:mysql /datadrive/mysql

# Set permissions (owner read/write/execute, others none)
sudo chmod 750 /datadrive/mysql

# Backup old directory (optional but recommended)
# sudo mv /var/lib/mysql /var/lib/mysql_old
sudo cp /var/lib/mysql /var/lib/mysql_old

# Copy data to new location using rsync (preserves permissions/ownership)
sudo rsync -av /var/lib/mysql/ /datadrive/mysql/

# Update MySQL config to use new data directory
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf
# Change: datadir = /datadrive/mysql

# Fix AppArmor (Ubuntu's security module blocks MySQL from accessing /datadrive)
# Add alias so AppArmor allows MySQL to see the new location
sudo nano /etc/apparmor.d/tunables/alias
# Add: alias /var/lib/mysql/ -> /datadrive/mysql/,

# Reload AppArmor to apply changes
sudo systemctl restart apparmor

# Allow MySQL to "pass through" the parent /datadrive folder
# (execute permission on parent directory is needed to access subdirectories)
sudo chmod +x /datadrive

# Start MySQL service
sudo systemctl start mysql

# Verify the new data directory is in use
mysql -u root -p -e "SELECT @@datadir"
```

---

### 15. A Apt-cacher.ng

Apt-Cacher NG is a caching proxy for software packages which are downloaded by Unix/Linux system distribution mechanisms from mirror servers accessible via HTTP.

* Apt-Cacher NG is a lightweight caching proxy server for Ubuntu and other Debian-based systems that stores downloaded .deb packages locally so multiple machines on your network do not have to download them repeatedly

Example

#### 1. Master zabbix01

```bash
# v1.1 - Install and start apt-cacher-ng on zabbix01
sudo apt update && sudo apt install -y apt-cacher-ng

systemctl is-active apt-cacher-ng

# vist http://ip-address:3412
# "Apt-Cacher NG Usage Information" page confirms the daemon is already running and serving requests on port 3142

sudo systemctl enable --now apt-cacher-ng


# v1.1 - Configure Zabbix HTTPS backend mapping and restrict pass-through hosts
echo "https://repo.zabbix.com/" | sudo tee /etc/apt-cacher-ng/backends_zabbix

grep -q "^Remap-zabbix:" /etc/apt-cacher-ng/acng.conf || echo "Remap-zabbix: file:backends_zabbix /zabbix ; file:backends_zabbix" | sudo tee -a /etc/apt-cacher-ng/acng.conf
grep -q "^PassThroughPattern:" /etc/apt-cacher-ng/acng.conf || echo "PassThroughPattern: ^(repo\.zabbix\.com|archive\.ubuntu\.com|security\.ubuntu\.com):443$" | sudo tee -a /etc/apt-cacher-ng/acng.conf

# Allow port 3142 from zabbix02

sudo systemctl restart apt-cacher-ng
sudo systemctl status apt-cacher-ng

```
#### 2. Subnode zabbix02

Replace <ZABBIX01_IP> with zabbix01's IP address.

```bash
# v1.1 - Configure APT proxy to zabbix01 on port 3142
echo 'Acquire::http::Proxy "http://<ZABBIX01_IP>:3142";' | sudo tee /etc/apt/apt.conf.d/01proxy


# v1.1 - Update and upgrade packages via zabbix01
sudo apt update && sudo apt upgrade -y
```



##### 2.1 Try wget zabbix proxy deb

If you are using wget on zabbix02 to download the Zabbix release .deb package, keep in mind that wget does not automatically use Acquire::http::Proxy from apt.conf.d unless you configure wget or environment variables—and wget over HTTPS ([https://repo.zabbix.com/](https://repo.zabbix.com/)...) won't go through apt-cacher-ng unless you download over http:// or pass a proxy/direct rule. Since zabbix01 and zabbix02 share the same OS, you can either fetch the .deb via http:// through the proxy or download it on zabbix01 and copy it over if zabbix02 cannot reach repo.zabbix.com directly.

```bash
# v1.2 - Point APT on zabbix02 to zabbix01 proxy and run update/upgrade using this file /etc/apt/apt.conf.d/01proxy from above step
sudo apt update && sudo apt upgrade -y

```

If zabbix02 can reach repo.zabbix.com over HTTP through the proxy (using the Remap-zabbix rule on zabbix01), use http:// and pass the proxy to wget

```bash
# v1.2 - Download Zabbix release package via wget through apt-cacher-ng
http_proxy="http://<ZABBIX01_IP>:3142" wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.0+ubuntu26.04_all.deb

# was it success or not?, if so ->
sudo dpkg -i zabbix-release_*.deb
sudo apt update
```

Alternative if wget Fails on zabbix02 (Copy from zabbix01)
Because zabbix02 can reach zabbix01 and both run the same OS, if wget on zabbix02 is blocked or fails on TLS/URLs, download the .deb on zabbix01 and copy it over:

```bash
# v1.0 - Download Zabbix 7.0 release package for Ubuntu 26.04 on zabbix01
mkdir -p ~/zabbix_offline_proxy && cd ~/zabbix_offline_proxy
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.0+ubuntu26.04_all.deb

ls -lh 
# and confirm the file is present with non-zero size.

# v1.0 - Copy Zabbix 7.0 release .deb to zabbix02
scp ~/zabbix_offline_proxy/zabbix-release_latest_7.0+ubuntu26.04_all.deb <USER>@<ZABBIX02_IP>:/tmp/
```

Because apt-cacher-ng is already configured on zabbix01 with repo.zabbix.com allowlisted and zabbix02 points to http://<ZABBIX01_IP>:3142, copy the release .deb to zabbix02 and let apt pull zabbix-proxy-sqlite3 and its dependencies through the proxy:

```bash
# v1.2 - On zabbix02: view copied .deb
cd /tmp
cp zabbix-release_latest_7.0+ubuntu26.04_all.deb /home/user-name/zabbix-release_latest_7.0+ubuntu26.04_all.deb

cd ~
ls
zabbix-release_latest_7.0+ubuntu26.04_all.deb

# Now go to 
### 15. Install zabbix proxy offline

```

#### 3. View Success and Failures on zabbix01

```bash
# v1.0 - View recent apt-cacher-ng access and cache hit/miss log
sudo tail -n 50 /var/log/apt-cacher-ng/apt-cacher.log

# v1.0 - View apt-cacher-ng errors and rejected requests
sudo tail -n 50 /var/log/apt-cacher-ng/apt-cacher.err

# v1.0 - Follow live logs and check service status
sudo journalctl -u apt-cacher-ng -n 50 --no-pager
sudo systemctl status apt-cacher-ng --no-pager
```


sudo tail -n 10 /var/log/apt-cacher-ng/apt-cacher.log on zabbix01 shows O on the first download and I on the reinstall.

* [I] means zabbix02 was served from zabbix01's local cache
* [O] means zabbix01 fetched it from the allowlisted upstream repository and cached it.


#### 4. Open the Web Report Page


```console
http://<ZABBIX01_IP>:3142/acng-report.html
```

On that page you can view cache hit/miss statistics, inspect stored repository files, and trigger cache expiration/cleanup without using the CLI.

It doesn't use a separate web server like Apache or Nginx—the apt-cacher-ng daemon itself has a built-in HTTP server compiled directly into it (written in C++).

When you visit http://<ZABBIX01_IP>:3142/acng-report.html, the apt-cacher-ng process listening on port 3142 handles the HTTP request directly and dynamically generates the report/status page.


Disk usage


```bash
# v1.0 - Check disk usage of apt-cacher-ng cache on zabbix01
sudo du -sh /var/cache/apt-cacher-ng

```
Clean Cache & Reset apt-cacher-ng on zabbix01

```bash
# v1.0 - Trigger cache expiration and cleanup via apt-cacher-ng web endpoint
curl -fsS "http://localhost:3142/acng-report.html?doExpire=Start+Scan+and%2For+Expiration#bottom" > /dev/null
sudo tail -n 30 /var/log/apt-cacher-ng/apt-cacher.log


```

#### 5. Where Cached Files Are Stored and disk usage

By default, apt-cacher-ng stores all cached files in /var/cache/apt-cacher-ng, and its disk usage depends entirely on how many repositories, architectures, and package versions your clients request—typically ranging from a few hundred MB for a single small node like zabbix02 up to several gigabytes if caching multiple Ubuntu releases or large package sets over time.

Where Cached Files Are Stored

* Default cache directory: /var/cache/apt-cacher-ng

* Configuration file controlling it: /etc/apt-cacher-ng/acng.conf (CacheDir: /var/cache/apt-cacher-ng)

* Inside /var/cache/apt-cacher-ng: You will see subdirectories per repository/mirror along with index/metadata and .deb package files.


https://manpages.ubuntu.com/manpages/resolute/man8/apt-cacher-ng.8.html


### 15. B Install zabbix proxy offline

Continue from apt-cacher-ng where we got the file.


```bash
# v1.2 - On zabbix02: install copied .deb and refresh apt metadata through proxy
cd /tmp
cp zabbix-release_latest_7.0+ubuntu26.04_all.deb /home/user-name/zabbix-release_latest_7.0+ubuntu26.04_all.deb

cd ~
ls
zabbix-release_latest_7.0+ubuntu26.04_all.deb

# next steps is install

# v1.2 - Install Zabbix 7.0 release package on zabbix02 and install SQLite3 proxy via proxy
sudo dpkg -i zabbix-release_latest_7.0+ubuntu26.04_all.deb
sudo rm -f /etc/apt/sources.list.d/zabbix-tools.list
sudo apt update

sudo apt install zabbix-proxy-sqlite3

rm -f ~/zabbix-release_latest_7.0+ubuntu26.04_all.deb /tmp/zabbix-release_latest_7.0+ubuntu26.04_all.deb



```

Now configure sqlite3 and zabbix

```bash
# Update configuration parameters in zabbix_proxy.conf (Active Proxy Mode)
sudo sed -i 's|^# ProxyMode=.*|ProxyMode=0|' /etc/zabbix/zabbix_proxy.conf
sudo sed -i 's|^ProxyMode=.*|ProxyMode=0|' /etc/zabbix/zabbix_proxy.conf
sudo sed -i 's|^Server=.*|Server=10.68.68.50|' /etc/zabbix/zabbix_proxy.conf
sudo sed -i 's|^Hostname=.*|Hostname=zabbix02|' /etc/zabbix/zabbix_proxy.conf
sudo sed -i 's|^DBName=.*|DBName=/var/lib/zabbix/zabbix_proxy.db|' /etc/zabbix/zabbix_proxy.conf

# Fix permissions on config files to allow zabbix user access
sudo chown -R zabbix:zabbix /etc/zabbix/
sudo chmod 750 /etc/zabbix/
sudo chmod 640 /etc/zabbix/zabbix_proxy.conf


# Create database directory and populate schema
sudo mkdir -p /var/lib/zabbix
sudo chown -R zabbix:zabbix /var/lib/zabbix
sudo chmod 750 /var/lib/zabbix

# Zabbix proxy creates and initializes the SQLite3 database automatically when it starts if the database file does not exist yet.
# It actually does.....


# Enable and start zabbix-proxy
sudo systemctl enable zabbix-proxy
sudo systemctl restart zabbix-proxy
sudo systemctl status zabbix-proxy

# Verify service logs
sudo tail -n 20 /var/log/zabbix/zabbix_proxy.log

# Enable the proxy with hostname in Administration->Create proxy

```

### 15. C Install zabbix-agent2 on zabbix proxy offline

Since the Zabbix 7.0 repository is already configured on zabbix02 and apt-cacher-ng is active on zabbix01, you can install zabbix-agent2 directly through the proxy on zabbix02

```bash
# v1.0 - Install Zabbix Agent 2 via apt-cacher-ng proxy and start service on zabbix02
sudo apt update && sudo apt install -y zabbix-agent2
sudo cp /etc/zabbix/zabbix_agent2.conf /etc/zabbix/zabbix_agent2.conf.bak


# v1.1 - Configure Zabbix Agent 2 for active checks only over port 10051 and start service
sudo sed -i 's|^ServerActive=.*|ServerActive=10.68.68.50|' /etc/zabbix/zabbix_agent2.conf
sudo sed -i 's|^Hostname=.*|Hostname=zabbix02|' /etc/zabbix/zabbix_agent2.conf

sudo systemctl enable --now zabbix-agent2
sudo systemctl status zabbix-agent2 --no-pager
sudo tail -n 20 /var/log/zabbix/zabbix_agent2.log

# Enable the agent with hostname in data collections as a normal host.
```

---

### 16. mv vs cp for 2 services and 1 cert (grafana and loki)


```bash

# create dir
azureuser@ansiblectr01:/usr/local/share$ sudo mkdir op

# ET phone home
cd ~

# copy with just path
cp zabbix_agent-7.0.32-windows-amd64-openssl.msi /usr/local/share/op/

# ET is home
cd /us/local/share/op

# ET is happy
ls
zabbix_agent-7.0.32-windows-amd64-openssl.msi
```
Since you use mv and/or cp, the safest practice is to include ownership and permissions as part of your renewal procedure.
The behavior differs slightly:

* mv within the same filesystem generally preserves ownership and permissions of the file being moved.
* cp creates a new file, which will typically be owned by the user performing the copy (or root if using sudo) and get default permissions based on the system's umask.
  

If you use mv on the same filesystem (for example, moving a file from one directory to another on the same disk), it preserves:
- Ownership
- Group
- Permissions (mode)
- Timestamps
- ACLs (if present)

This is because mv simply renames the file; it doesn't create a new one.

By default, cp creates a new file in the destination.
Typically:

- File contents are copied.
- The destination file gets new ownership (usually the user running cp, e.g. root if using sudo).- Permissions are based on the source file and the system umask.- Timestamps are updated unless you ask to preserve them.




Check permissions


```bash
sudo -u loki test -r /etc/loki/certs//appvm02.lima.net.key && echo "Loki can read"
sudo -u grafana test -r /etc/grafana/appvm02.lima.net.key && echo "Grafana can read"

# To check for ACLs (if they are in use):
getfacl /etc/grafana/appvm02.lima.net.key
getfacl /etc/loki/certs//appvm02.lima.net.key

```
The better solution is to let both services share access via a common Unix group, but we still have to sett file / group permission everytime.

Pain, I tell you, use a share.

Example loki grafana

```bash

# current
/usr/local/share/op/
├── appvm02.lima.net.csr
├── appvm02.lima.net.key
└── appvm02.lima.net.pem


appvm02.lima.net


# before run openssl, rename certs in /usr/local/share/op/
cd /usr/local/share/op/
mv appvm02.lima.net.csr appvm02.lima.net.csr_2025
mv appvm02.lima.net.key appvm02.lima.net.key_2025
mv appvm02.lima.net.pem appvm02.lima.net.pem_2025

openssl req -new -newkey rsa:2048 -nodes -keyout appvm02.lima.net.key -out appvm02.lima.net.csr

No 
# enter
# enter
# Lima ASA
# Lima Light CA
  appvm02.lima.net
# enter no mail
# enter no password
# enter no optional company name


# assuming /etc/grafana/grafana.ini
# cd /etc/grafana
# sudo grep 'cert_key' grafana.ini
# sudo grep 'cert_file' grafana.ini

# sudo cp /usr/local/share/op/appvm02.lima.net.pem /etc/grafana/
# sudo cp /usr/local/share/op/appvm02.lima.net.key /etc/grafana/

# assuming /etc/loki/config.yml
# cd etc/loki
# sudo grep 'cert_file' config.yml
# sudo grep 'key_file' config.yml

mv keeps permission

sudo cp /usr/local/share/op/appvm02.lima.net.pem /etc/loki/certs/
sudo cp /usr/local/share/op/appvm02.lima.net.key /etc/loki/certs/


# sudo systemctl restart grafana-server
sudo systemctl restart loki

# visit loki and verify new cert

https://appvm02.lima.net:3100/ready

https://appvm02.lima.net:3100/loki/api/v1/status/buildinfo

# visist grafana
# https://appvm02.lima.net:3000/

# remove old key when the new works
```


### 17 systemd-timesync or chrony ?

```bash

date

timedatectl status

# what is configured?

systemctl is-active systemd-timesyncd chrony
inactive
active

# check it
chronyc sources -v && chronyc tracking

# # Verification: Look at the S (state) column and Reach column in chronyc sources -v. If all sources show ^? and Reach is 0, chrony is blocked from reaching the configured upstream NTP servers (typically outbound UDP port 123).

# example ntp 
nc -zvu 10.68.10.10 123
Connection to 10.68.10.10 123 port [udp/ntp] succeeded!

# Confirmed active daemon and tested NTP reachability
sudo chronyd -Q 'server 10.68.10.10 iburst'

# Disabled unreachable public pools
sudo sed -i 's/^pool /#pool /g' /etc/chrony/sources.d/ubuntu-ntp-pools.sources

# Added the internal NTP server: Created a drop-in source file pointing to 10.68.10.10
echo "server 10.68.10.10 iburst prefer" | sudo tee /etc/chrony/sources.d/internal-ntp.sources


# Allowed stepping large offsets at any time: Overrode makestep 1 3 via /etc/chrony/conf.d/ so chrony always jumps a multi-minute boot offset:
echo "makestep 1.0 -1" | sudo tee /etc/chrony/conf.d/99-makestep.conf

# Restarted, stepped, and verified: Reloaded chrony, jumped the clock immediately, and confirmed ^* and System clock synchronized: yes

sudo systemctl restart chrony && sudo chronyc makestep
chronyc sources -v && timedatectl status

```

chrony has two ways to fix a clock that is off: slewing (gradually speeding up or slowing down the clock by tiny fractions of a second so running apps don't notice) and stepping (instantly jumping the clock forward or backward to the exact time).

Why slewing fails on a 5-minute offset: Slewing is safe for small millisecond drifts, but correcting a 300-second (5-minute) gap by slewing takes roughly 7 days.

That is what we fix in 99-makestep.conf

## Troubleshooting

### Disk, Big Files, and Journalctl

```bash
# Check disk
df -h /

# Find large directories
sudo du -ah / 2>/dev/null | sort -rh | head -n 20

# Find large files
find / -type f -size +1G

# Check log directory
ls -lh /var/log

# Journal disk usage
journalctl --disk-usage

# Tail journal
journalctl -f

# Grep journal
journalctl -g zabbix

# Truncate large file
truncate -s 100M filename
```

---

### Production Server Down

```bash
# 1. Load
top
htop
uptime


# 2. Memory
free -m

# 3. Disk
df -h
# size of files
du -sh *

# 4. Heavy resource
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head 

ps aux --sort=-%cpu | head
ps aux --sort=-%mem | head

# 5. Service and logs
journalctl -f
journalctl -g zabbix
journalctl -p err -n 50 --no-pager
tail -n 100 /var/log/syslog

# 6. List ports
ss -ltn
ss -ant 'sport = :10050'
```

---

### Zabbix Troubleshooting

```bash
# Versions
zabbix_server --version
zabbix_agentd --version

# Logs
sudo tail -f /var/log/zabbix/zabbix_server.log
sudo grep 'failed' /var/log/zabbix/zabbix_server.log

# MySQL connection
cd /etc/zabbix
sudo grep 'DBPort' zabbix_server.conf
sudo grep 'DBPassword' zabbix_server.conf
sudo grep 'DBUser' zabbix_server.conf
sudo grep 'DBHost' zabbix_server.conf

mysql -h servername --port=3306 -u zabbix --password=the-password

# Reset Admin password
mysql -u root -p
USE zabbix;
UPDATE users SET passwd=MD5('zabbix') WHERE username='Admin';
FLUSH PRIVILEGES;

# Check tables
mysqlcheck -h servername --port=3306 -u zabbix --password=the-password --databases zabbix
```

---

### /dev/null

```bash
# /dev/null is a "black hole" - discards all data written to it
# Use to suppress output

# Example: quiet install
sudo apt install vlc > /dev/null
```

---

### SSH Error: Max Authentication Attempts

```bash
# Add to /etc/ssh/sshd_config
sudo nano /etc/ssh/sshd_config
AllowUsers username
```

---

## Linux Concepts

### Loadable Kernel Module

Loadable Kernel Modules (LKMs) are pieces of code that can be loaded into or unloaded from the kernel on demand without needing to reboot the entire system. They act like "plug-ins" for your operating system.

| Module                        | Description                                                              |
| ----------------------------- | ------------------------------------------------------------------------ |
| `usb-storage`                 | Allows the system to talk to USB flash drives and external hard disks    |
| `ext4`                        | The standard file system for most Linux distributions                    |
| `iptable_filter` / `nftables` | The backbone of the Linux firewall (Netfilter)                           |
| `bridge`                      | Allows the kernel to act like a network switch (vital for VMs or Docker) |

---
## Linux Filesystem Abstractions

In Linux, the **"everything is a file"** philosophy means that nearly all system resources—hardware devices, processes, directories, and network sockets—are represented as data streams within the file system.

| Concept                         | Description                                                          |
| ------------------------------- | -------------------------------------------------------------------- |
| **Unified Interface**           | Hardware (e.g., hard drives, mice) is represented as files in `/dev` |
| **File Descriptor Abstraction** | Kernel abstracts resources into file descriptors                     |
| **Virtual Filesystem**          | `/proc` and `/sys` represent kernel data structures as files         |

---

## Sys Admin Drill

Think of this like a "warm-up" for a sysadmin. Every time you open your terminal, run through these four categories. Don't just read them—type them!
In a real sysadmin job, 90% of your day starts with: 

* Where is the problem (tail)
* which process is causing it (top)
* and do we have space to fix it (df)?


--- 
***Ubuntu.⭐***

```bash
# 1. The "Orientation" (Where am I?)
pwd

# show all users
w

# list all folder after /
ls -ld /*/

# to get the date and time of a file in Linux, use the stat, ls
ls -l filename.txt
stat filename.txt

# list all files in
ls /var/log/zabbix/

# create a share so all can access.
cd /usr/local/share/
# Creating the folder op inside /usr/local/share is an excellent choice. It perfectly adheres to the Linux Filesystem Hierarchy Standard (FHS) for custom, shared system data.
sudo mkdir op

# remove it
sudo rm -r op

# It dictates who can read (r), write (w), or execute (x) a file across three user classes
sudo chmod 775 /usr/local/share/op
# 7 (Owner)      7 (Group)     5 (Everyone Else)

# check security on folder
ls -ld op
drwxrwxr-x 2 root root 4096 Jul 10 08:16 op

# 
stat -c "%a" path/to/file

# On Debian and almost all other Linux distributions, users is a built-in, default system group
# Because you ran the command using sudo, the folder is owned by root:root (User: root, Group: root).
# Changes the group to 'users' so normal team members can write to it without using sudo.
# Grant group write access and group ownership to all existing files inside the folder
sudo chown -R :users /usr/local/share/op
sudo chmod -R g+w /usr/local/share/op

# Set SGID bit on the directory so any NEW file created automatically belongs to 'users'
sudo chmod g+s /usr/local/share/op

# check security on folder after change
ls -ld op
drwxrwxr-x 2 root users 4096 Jul 10 08:16 op

# check groups
groups
# are you a member, else
sudo usermod -aG users "$USER"
# You do not need to restart the server or close your SSH session to activate the new group. Use newgrp to start a fresh subshell with updated group permissions immediately:
newgrp users

# Test creating a new file
touch /usr/local/share/op/test.txt

# Test editing an existing file
nano /usr/local/share/op/file.txt


# List files (adds a / to folders so you can tell them apart).
ls -F

# See the "hidden" secrets and file sizes show
ls -lah
# S sort by size show
ls -lahS
# List files in long format sorted by size with sizes explicitly in Megabytes.
ls -laS --block-size=M
# sort by date
ls -laht

# 2. The "Health Check" (Is the server okay?)

# display free and used memory
free -h

# display processes
top -d 5
# top , -n 1 (1 time, a snapshot), -b raw clean text
top -n 1 -b | head -n 20
# top , -n 1 (1 time, a snapshot), -b raw clean text 
top -n 1 -b | head -n 20 | tee cpu_usage.tx
# append it
top -n 1 -b | head -n 20 | tee -a cpu_usage.txt

# pid is first, get service that pid is running
systemctl status 987 # the PID you want to check from top

# htop - enhanced version (install if needed)
# sudo apt update
# sudo apt install htop
htop -d 50
# tab toggle Main / IO

# system space usage
df -h
df -h /
df -h | tee disk_report.txt

# list block devices
lsblk

# file space usage for current folder
du -sh .
# file space usage for files in current folder.
du -sh *
# check loki for example
sudo du -sh /var/lib/loki/*

uptime

# 3. The "Detective" (Finding things)
# Find config file, look at output
systemctl status grafana-server.service 

# List active systemd service units currently in a running sub-state.
systemctl list-units --type=service --state=running
# List all active services (including finished one-shot background tasks):
systemctl list-units --type=service --state=active
# List all installed service units regardless of state (enabled, disabled, active, inactive):
systemctl list-unit-files --type=service

# Lists all non-system, user-installed applications that are actively listening for incoming TCP/UDP network connections, 
# showing their open ports, Process IDs (PIDs), and binary names.
sudo ss -tulpn | grep LISTEN | grep -vE '(systemd-|dbus|cron|rsyslog|udevd)'

# grep stuff
sudo grep "error" /var/log/zabbix/zabbix_server.log
# last 10
sudo grep "error" /var/log/zabbix/zabbix_server.log | tail -n 10
# tee 4ever
sudo grep "error" /var/log/zabbix/zabbix_server.log | tail -n 10 | tee error_report_zabbix.txt 
#  -i, --ignore-case
sudo grep -i "error" /var/log/syslog | tee error_report.txt
cat error_report.txt
cat error_report.txt | grep -i "19:23:12.836770*"

# configuration grep multiple parameters
sudo grep -E 'DBName|DBUser' zabbix_server.conf
sudo grep -E 'DBName|DBUser|DBPass*' zabbix_server.conf

# journal syslog errors, global
sudo journalctl -u loki.service -n 50 --no-pager
# v1.0.0
sudo journalctl -u mysql -n 50 --no-pager
# v1.0.0
sudo journalctl -u zabbix-server -n 50 --no-pager
# v1.1.0
# Purpose: Read the last 50 lines of Grafana server logs without a pager.
sudo journalctl -u grafana-server -n 50 --no-pager
# You might notice that you don't always have to type .service at the end. 
# Systemd automatically assumes you mean a service unit if you pass a plain name.

# The Real-Time Pro
# (This looks specifically in the /etc folder for configuration files).
find /etc/ -name "*.conf"

# Search by name (case-insensitive):
sudo find / -iname mqtt2prometheus.yaml

tail -f /var/log/syslog
tail -n 20 /var/log/syslog | tee recent_logs.txt

# 4. The Location Tools: Understanding which vs. whereis

# Metacognitive Tip: 
# When you're stuck, ask yourself:
# Do I just need to run this file (which), 
# or do I need to study it (whereis)?" 
# This helps you pick the right tool for the job.

# Shows the path of the executable that would run if you typed the command
which zabbix_server
which python3

# Think of whereis as the "Big Brother" of which. It’s more thorough. It doesn't just look for the executable; 
# it also looks for the source code and the manual pages (documentation)
whereis zabbix_server
whereis python3

```
---

***sudo nano script.sh, #/bin/bash.⭐***

| Code | Permission             |
| ---- | ---------------------- |
| `0`  | No permission          |
| `1`  | Execute                |
| `2`  | Write                  |
| `3`  | Write + Execute        |
| `4`  | Read                   |
| `5`  | Read + Execute         |
| `6`  | Read + Write           |
| `7`  | Read + Write + Execute |

```bash
# 1. Create
sudo nano script.sh

#!/bin/bash
echo "Hi there"

# 2. Authorize, adds execute permission to the owner, group, and others
chmod +x script.sh 

# 3. Test, run it
bash script.sh
./script.sh

# View permission
ls -l script.sh
# -rwxr-xr-x 1 root root 16 May 10 17:32 script.sh

# 4. Standardize, change permissions, The standard web/script permission
# User has full (rwx), group and others have read and execute (r-x)
chmod 755 script.sh              
       
# 5. Transfer, change owner from root to imsdal
sudo chown imsdal file.txt

# View permission
ls -l script.sh
# -rwxr-xr-x 1 imsdal root 16 May 10 17:32 script.sh

```

***You can use Git Bash on windows for super quick 5 min drill.*** 

```bash
pwd
cd c:\RabbitmqBaseFolder
ls -F
ls -lah
df -h | tee disk_report.txt

cat disk_report.txt

find . -name "*.conf"

tail -n 20 log/rabbit\@BER-0803.log

grep -i "jim" names.txt
grep -i "admin22" log/rabbit\@BER-0803.log
grep -i "failed" log/rabbit\@BER-0803.log | tail -n 10
grep -i "failed" log/rabbit\@BER-0803.log | tail -n 10 | tee failed_report_rabbit.txt
cat failed_report_rabbit.txt
```

## The Linux House

![linux house](https://github.com/spawnmarvel/todo-and-current/blob/main/bash/images__and_pdf/linux_house.jpg)