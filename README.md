# Ubuntu Server Updater

A lightweight Bash script designed to simplify routine maintenance on Ubuntu servers by automating package updates, package cache cleanup, logging, and reboot detection.

This project was created for personal use in a homelab environment.

## Features

- Updates package lists and installs available package upgrades.
- Cleans downloaded package files to free disk space.
- Automatically reboots the system if a reboot is required.
- Records update output and timestamped status messages in a log file.
- Provides color-coded terminal messages.
- Checks for root privileges before execution.
- Includes error handling and appropriate exit codes.

## Requirements

- Ubuntu with the APT package manager.
- Bash.
- Root or sudo privileges.
- An active internet connection.

## Installation

Download `serverUpdate.sh` from this repository and make it executable:

```bash
chmod +x serverUpdate.sh
```

## Usage

Run the script with sudo privileges:

```bash
sudo ./serverUpdate.sh
```

The script will perform package updates, clean the package cache, and check whether the system requires a reboot.

**Warning:** If a reboot is required, the script will automatically restart the system without additional confirmation. It is recommended to run this script during a maintenance window.

## Logging

Logs are stored at:

```text
/var/log/serverUpdate.log
```

To view the log file:

```bash
sudo cat /var/log/serverUpdate.log
```

To view the most recent 50 lines:

```bash
sudo tail -n 50 /var/log/serverUpdate.log
```

The script appends to the existing log file rather than overwriting it. Log rotation can be configured separately using `logrotate`.

## Exit Codes

| Exit Code | Description |
| --- | --- |
| 0 | Script completed successfully |
| 1 | Insufficient privileges or a detected command failure |

## Testing and Limitations

This script was developed and tested on Ubuntu Server 24.04 LTS in a personal homelab environment.

Package updates, cache cleanup, logging, root privilege detection, and the no-reboot-required condition have been successfully tested.

- Automatic reboot execution has not yet been tested.
- Unattended execution through cron has not yet been validated.
- Some package upgrades may require interactive input.
- Packages held back by APT or deferred due to phased updates may not be installed.
- Automatic removal of unused packages is intentionally excluded.

## Author

Ryan Koblentz

Created: December 2, 2026

## AI Assistance

OpenAI ChatGPT was used for Bash syntax guidance, code review, and troubleshooting during the development of this project.

The script was written, reviewed, and tested by the author.

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.

## Disclaimer

This software is provided as-is, without warranty. Users are responsible for reviewing the script, maintaining backups, and ensuring compatibility with their systems before execution.

This script performs system-level package upgrades and may automatically reboot the host. Test in a non-production environment before deploying to critical infrastructure.

Use at your own risk.
