import json
import os
import pytest
from unittest.mock import MagicMock, patch

os.environ["DYNAMODB_TABLE"] = "test-table"
os.environ["AWS_REGION"] = "us-east-1"

import sys
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
from src.lambda.handler import lambda_handler


def _make_event(bucket="my-bucket", key="test/file.csv", size=1024):
    return {
        "Records": [
            {
                "s3": {
                    "bucket": {"name": bucket},
                    "object": {"key": key, "size": size},
                }
            }
        ]
    }


@patch("src.lambda.handler.get_dynamodb")
def test_registers_item(mock_ddb):
    mock_table = MagicMock()
    mock_ddb.return_value.Table.return_value = mock_table

    result = lambda_handler(_make_event(), {})

    assert result["statusCode"] == 200
    mock_table.put_item.assert_called_once()
    item = mock_table.put_item.call_args[1]["Item"]
    assert item["bucket"] == "my-bucket"
    assert item["file_key"] == "test/file.csv"
    assert item["size_bytes"] == 1024


@patch("src.lambda.handler.get_dynamodb")
def test_empty_records(mock_ddb):
    result = lambda_handler({"Records": []}, {})
    assert result["statusCode"] == 200
    mock_ddb.return_value.Table.return_value.put_item.assert_not_called()
