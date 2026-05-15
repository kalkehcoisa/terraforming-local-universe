import json
import os
import boto3
from datetime import datetime, timezone


def get_dynamodb():
    endpoint = os.environ.get("DYNAMODB_ENDPOINT")
    kwargs = {"region_name": os.environ.get("AWS_REGION", "us-east-1")}
    if endpoint:
        kwargs["endpoint_url"] = endpoint
    return boto3.resource("dynamodb", **kwargs)


def lambda_handler(event, context):
    table_name = os.environ["DYNAMODB_TABLE"]
    table = get_dynamodb().Table(table_name)

    for record in event.get("Records", []):
        bucket = record["s3"]["bucket"]["name"]
        key = record["s3"]["object"]["key"]
        size = record["s3"]["object"].get("size", 0)

        item = {
            "file_key": key,
            "bucket": bucket,
            "size_bytes": size,
            "processed_at": datetime.now(timezone.utc).isoformat(),
        }
        table.put_item(Item=item)
        print(f"Registered: {bucket}/{key}")

    return {"statusCode": 200, "body": json.dumps("OK")}
