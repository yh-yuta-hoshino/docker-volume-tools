# docker-volume-migration-tool

This tool is designed to facilitate the migration of Docker volumes from one volume to another.

## Basic

The tool uses the `alpine` image as the migration container.
It mounts the source and destination volumes to the container and runs a command to remove the content of the destination volume and copy the content from the source volume to the destination volume.

## Usage

You can use the script `migrate.sh` to perform the migration.

```sh
./migrate.sh <source_volume> <destination_volume>
```

> **WARN:** The script will **remove all content** in the destination volume before copying the content from the source volume.
>
> **NOTE:** You need administrative privileges to run the script.

## Internal command

Command that executed by the migration container:

```sh
ash -c "rm -rf /to/* && cp -av /from/. /to/"
```
