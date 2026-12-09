# Linux System Monitoring and Alerting Script

## Project Overview
This project uses Bash scripting to monitor Linux
system resources and display alerts when usage
exceeds predefined thresholds.

## Features
- Displays system hostname, date and uptime.
- Monitors disk usage.
- Monitors memory usage.
- Displays top CPU-consuming processes.
- Displays top memory-consuming processes.
- Saves monitoring output in a log file.

## Thresholds
- Disk usage warning: 80%
- Memory usage warning: 80%

## Requirements
- Linux operating system
- Bash shell
- Git

## Usage

1. Clone the repository.
2. Navigate to the project directory.
3. Give executable permission:

   chmod +x system_monitor.sh

4. Run the script:

   ./system_monitor.sh

## Log File
Monitoring output is saved in:

logs/system_monitor.log

## What I Learned
- Linux commands
- Bash scripting
- Conditional statements
- System resource monitoring
- Git and GitHub
- Logging and automation
## Sample Output

onitoring started at: 2026-12-09 10:30:00

SYSTEM MONITORING TOOL

Hostname: ubuntu
Uptime: up 44 minutes

DISK USAGE
Disk Usage: 32%
Disk usage is NORMAL.

MEMORY USAGE
Memory Usage: 30%
Memory usage is NORMAL.

The script also displays the top CPU and memory-consuming processes.

## Project Structure

```text
system-monitoring-script/
│
├── system_monitor.sh
├── logs/
│   └── system_monitor.log
└── README.md
```

## Future Improvements

- Add email alerts for high resource usage.
- Automate monitoring using cron jobs.
- Improve error handling and logging.
