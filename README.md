# Shell Scripting for DevOps

Bash scripts I wrote while learning Linux automation, from basics to small ops tools that run on a server via cron.

## Ops scripts

| Script | What it does |
|---|---|
| `backup.sh <src> <dest>` | Creates a timestamped `.tar.gz` backup of a directory and prints its size. Uses `set -euo pipefail`. |
| `log_rotate.sh <log_dir>` | Gzips `*.log` files older than 7 days and deletes `.gz` files older than 30 days. |
| `maintenance.sh` | Wrapper meant for cron: runs log rotation + backup and appends output to a log file. |
| `health_check.sh` | Prints date, CPU load, memory and root disk usage. |
| `system_info.sh` | Hostname, OS, uptime, disk and memory report, organised into functions. |
| `check_disk.sh` | Disk and memory usage. |
| `package.sh` | Installs `nginx`, `curl` and `wget` if missing (Debian/Ubuntu, run as root). |
| `service_check.sh` | Checks whether a systemd service exists and optionally installs it. |

### Run maintenance daily with cron

```bash
chmod +x *.sh
crontab -e
# every day at 02:00
0 2 * * * /home/ubuntu/script/maintenance.sh
```

`maintenance.sh` uses paths under `/home/ubuntu/script/`. Change them to match your server.

## Bash fundamentals

| Topic | Scripts |
|---|---|
| Variables and arguments | `variable.sh`, `arguments_demo.sh`, `great.sh`, `greet.sh`, `hello.sh` |
| Conditions | `check_number.sh`, `file_check.sh` |
| Loops | `for_loop.sh`, `while_loop.sh`, `count.sh` |
| Functions and scope | `functions.sh`, `local_demo.sh` |
| Error handling | `strict_demo.sh`, `test.sh` (`set -euo pipefail`), `safe_script.sh` |

## Usage

```bash
git clone https://github.com/onkarghugare08/Shell_scripting.git
cd Shell_scripting
chmod +x *.sh
./backup.sh /var/www ./backups
./log_rotate.sh /var/log/myapp
```
