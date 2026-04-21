#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <host_dir> <dest_volume>"
    echo "Example: $0 ./path/my-data volume-b"
    exit 1
fi

HOST_SRC=$(realpath "$1")
VOLUME_DST=$2

if [ ! -d "$HOST_SRC" ]; then
    echo "Error: Host directory ${HOST_SRC} does not exist."
    exit 1
fi

echo "Copying data from host [${HOST_SRC}] to volume [${VOLUME_DST}] ..."

docker run --rm \
    -v "${HOST_SRC}:/SRC:ro" \
    -v "${VOLUME_DST}:/DST" \
    alpine ash -c "rm -rf /DST/* && cp -av /SRC/. /DST/"

echo "Done."
