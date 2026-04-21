# docker-volume-tools

This repository includes some convenient tools for docker volume.

## Basic

The tools uses the `alpine` image as the operational container.
It mounts the source and destination volumes to the container and runs a command to complete each tasks.

## Usage

You can use the script listed below to perform.

> **NOTE:** You need administrative privileges to run the script.

### v2v-copy: volume-to-volume data copy

```sh
./v2v-copy.sh <source_volume> <destination_volume>
```

> **WARN:** The script will **remove all content** in the destination volume before copying the content from the source volume.

### h2v-copy: host-to-volume data copy

```sh
./h2v-copy.sh <host_path> <destination_volume>
```

> **WARN:** The script will **remove all content** in the destination volume before copying the content from the source volume.
