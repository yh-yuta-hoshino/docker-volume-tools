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
bash v2v-copy.sh <source_volume> <destination_volume>
```

> **WARN:** The script will **delete non-hidden entries** in the destination volume before copying the content from the source volume.

### h2v-copy: host-to-volume data copy

```sh
bash h2v-copy.sh <host_dir> <destination_volume>
```

> **WARN:** The script will **delete non-hidden entries** in the destination volume before copying the content from the source volume.

## Requirements and checks

Use Bash and a running Docker daemon with access to the Alpine image.
Host copies also require realpath. Use distinct source and destination
locations and back up the destination first. Hidden entries may remain.
Check Docker output for errors even if the script prints Done.

From the repository root, run `sh .paseo/check.sh` with Git, Python 3.9+,
Bash and standard Unix tools. CI runs `sh scripts/test.sh`. Both check
syntax, invalid inputs and Docker arguments without touching volumes.
See [Renovate setup](.template/docs/RENOVATE.md) for dependency updates.
