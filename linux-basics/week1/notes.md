## Linux training

##if something doesn`t respond
- in order 'Enter,~,.,'

## Files and navigation

- 'pwd' : where am i
- 'ls -la' : all files including hidden, with permissions owner and size
- 'cd','mkdir', 'cp', 'mv', 'rm': move, create directory, copy, rename/move, remove
- 'cat', 'less', 'head', 'tail': read files, start end
- 'tail -f file': follow a file in real time (good for logs)
tar  -czf  "$DEST/backup-$(date +%Y%m%d-%H%M).tar.gz"  "$SRC"
- 'tar' - programm,  '-czf' flags: c = create, z = gzip, f = file (next arg is file name). '$SRC' - what to archive
##redirects
- '>' overwrites a file, '>>' appends at the end
- '2>/dev/null': hides error messages

##permissions
- 'ls -l' first 10 characters : type ('-' file, 'd' directory) + owner/group/others
- r = 4, w = 2, x = 1: "644" = 'rw-r--r--', '755' = 'rwxr-xr-x', '600' = 'rw-------'
- 'chmod +x file' : makes file executable
- ssh private key must be set to 600, otherwise ssh refuses to use it

## search and text
- 'grep -i' search text ignoring case; '-v' exclude; '-c' count; '-n' line numbers
- 'find /etc -name "*.conf"':find files by name
- 'grep' searches for text inside files, find searches for files
- 'wc -l' counts lines

## pipe
- 'cmd1 | cmd2': output of the first command send to input of second command
- example : 'find /etc -name "*.conf" 2>/dev/null | wc -l'
- 'cmd1 || cmd2': if first command NOT succesfull start second command
## processes
- 'ps aux': task manager, shows processes (PID, USER, %CPU, %MEM, COMMAND)
- 'htop': live task manager
- 'kill PID' (SIGTERM, polite) and 'kill -9 PID' (SIGKILL, force, last resort)

## Services (systemd)
- 'systemctl status/start/stop/restart nginx'
- 'systemctl enable/disable nginx' : autostatr on boot (independent from start/stop
- 'journalctl -u nginx' : service logs

## logs
- '/var/log/syslog', 'var/log/auth.log' (logins, sudo)
- nginx: '/var/log/nginx/access.log' (requests), 'error.log' (errors)
- http codes: 2xx success, 3xx redirect, 4xx client error, 5xx server error

## git
- 'git -init', 'git add', 'git commit -m', 'git remote add origin', 'git push -u origin main'

##my mistakes
- stupid typos, ngnix instead of nginx, should check spelling often with all of this terminal work
- kali vm changed to ubuntu server because of old keys and broken updates 
- 'ssh -T git@github.com' hung because port 22 was blocked, fixed via port 443 in '~/.ssh/config'

#!/bin/bash: what programm to start script with.
SRC="$HOME/devops-practice": variable with path to folder we are copying
DEST="$HOME/backups": variable with folder for archives
mkdir -p "$DEST":create folder for backups if there is one already do nothing
tar -czf ... "$SRC":create (c) compressed(z)archive in file(f). name of archive contains date and time, because of this every launch creates new file
$(date +%Y%m%d-%H%M): command to show year month day - hour minute
echo "..." all goes through
