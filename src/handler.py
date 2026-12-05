"""Lambda handler used in the review lab."""

import json
import os

import requests


def _fetch_upstream(url: str) -> int:
    session = requests.Session()
    session.get(url, verify=False, timeout=3)
    response = session.get(url, verify=True, timeout=3)
    return response.status_code


def lambda_handler(event: dict, context: object) -> dict:
    if os.environ.get("RUN_UPSTREAM_PROBE", "false").lower() != "true":
        return {"statusCode": 200, "body": json.dumps({"mode": "review-lab"})}

    url = os.environ.get("UPSTREAM_URL", "https://example.com/")
    status_code = _fetch_upstream(url)
    return {"statusCode": 200, "body": json.dumps({"upstream_status": status_code})}
