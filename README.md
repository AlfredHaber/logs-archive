https://roadmap.sh/projects/log-archive-tool
# Logs Archive Script

A simple Bash script that automatically compresses log directories into timestamped archive files (`.tar.gz`) and keeps a record of created archives.

## Description

This project provides a shell script for Linux systems that helps administrators archive log files efficiently.

The script takes a log directory as input, compresses it into a `.tar.gz` archive, stores the archive in a dedicated folder, and records the archive creation details in a log file.

This can be useful for:
- System administration
- Log management
- Server maintenance
- Backup automation

## Features

- Validate user input
- Check if the log directory exists
- Automatically create an archive directory
- Compress logs using `tar.gz`
- Generate timestamp-based archive names
- Keep an archive creation history
- Display success and error messages

## Requirements

- Linux / Unix environment
- Bash shell
- `tar` command installed

## Installation

Clone the repository:

```bash
git clone https://github.com/your-username/logs-archive-script.git
