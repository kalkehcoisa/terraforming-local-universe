#!/usr/bin/env bash
set -euo pipefail

BUCKET="uploads-bucket"
FILE=$(mktemp /tmp/test-XXXX.csv)
echo "id,name,value" > "$FILE"
echo "1,foo,100" >> "$FILE"

aws --endpoint-url=http://localhost:4566 s3 cp "$FILE" "s3://$BUCKET/test/$(basename $FILE)"
echo "Uploaded $(basename $FILE) to s3://$BUCKET/test/"
rm "$FILE"
