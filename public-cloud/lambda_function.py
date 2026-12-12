import json
from datetime import datetime, timezone

def lambda_handler(event, context):
    params = event.get("queryStringParameters") or {}
    user_msg = params.get("msg", "Hello from CloudVault Serverless!")

    response_data = {
        "service": "CloudVault Serverless API",
        "cloud_layer": "PUBLIC CLOUD (AWS Lambda)",
        "region": "ap-southeast-2 (Sydney)",
        "status": "ONLINE",
        "input_received": user_msg,
        "timestamp_utc": datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC"),
        "note": "Executed on-demand without a 24/7 server"
    }

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(response_data, indent=2)
    }