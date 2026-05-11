#!/bin/bash

set -euo pipefail

if [ "$#" -ne 1 ]; then
	echo "Usage <file_path>"
	exit 1
fi

FILE_PATH=$1

while IFS= read -r line
do
	if [[ "$line" == *"WINNER"* ]];then
		echo "[SPAM] - $line"
	else
		echo "[SAFE] - $line"

	fi
done < "$FILE_PATH"

