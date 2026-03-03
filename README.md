# Minecraft

This repository contains my Minecraft server configuration.

## Getting started

Before running any script, make sure they are executable:

```sh
# For example, make backup script executable
chmod +x scripts/backup.sh
```

### Scripts

- `scripts/backup.sh`: Backs up the server data.
- `scripts/restart.sh`: Restarts the server.
- `scripts/watchdog.sh`: Monitors the server and automatically triggers a restart if it detects the server is down.

### Cron jobs

`backup.sh` and `watchdog.sh` are intended to be run as cron jobs.  
Example setup:

```sh
# Run backup every day at 3am
0 3 * * * /path/to/scripts/backup.sh

# Run watchdog every 5 minutes
*/5 * * * * /path/to/scripts/watchdog.sh
```

### Configuration

- `eula.txt`: Confirms acceptance of [Mojang's EULA](https://aka.ms/MinecraftEULA). Must contain `eula=true` for the server to start.
- `user_jvm_args.txt`: JVM flag options used when starting the server.
- `server.properties`: Server configuration properties.
