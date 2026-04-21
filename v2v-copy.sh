#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_volume> <dest_volume>"
    echo "Example: $0 volume-a volume-b"
    exit 1
fi

VOLUME_SRC=$1
VOLUME_DST=$2

echo "Copying data from ${VOLUME_SRC} to ${VOLUME_DST} ..."

docker run --rm \
    -v "${VOLUME_SRC}:/SRC:ro" \
    -v "${VOLUME_DST}:/DST" \
    alpine ash -c "rm -rf /DST/* && cp -av /SRC/. /DST/"

echo "Done."
