import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def lambda_handler(event, context):
    """Handle GET /orders?customerId=... from API Gateway (Lambda proxy integration)."""
    logger.info("%s %s", event.get("httpMethod"), event.get("path"))
    # API Gateway sends null when there are no query parameters.
    params = event.get("queryStringParameters") or {}
    customer_id = params.get("customerId", "world")
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps({"message": f"Hello, {customer_id}!"}),
    }
