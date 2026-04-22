#!/bin/bash

cwd=$(dirname "$(realpath "$0")")

version_file=$cwd/ext4.vhdx.zst.version

if [ ! -f "$version_file" ]; then
    echo -n 1 > "$version_file"
else
    read -r version < "$version_file"
    version=$((version + 1))
    echo -n $version > "$version_file"
fi
