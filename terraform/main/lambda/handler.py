import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

# Simulated data, same shape as in agent.py.
_ORDERS = {
    "ORD-1001": {
        "orderId": "ORD-1001",
        "customerId": "C001",
        "customerName": "Alice Johnson",
        "customerEmail": "alice@example.com",
        "status": "delivered",
        "orderDate": "2026-09-01",
        "deliveryDate": "2026-09-06",
        "items": [
            {"productId": "P001", "name": "Classic Blue Backpack", "quantity": 1, "price": 49.99},
            {"productId": "P003", "name": "Stainless Steel Water Bottle", "quantity": 2, "price": 24.99},
        ],
        "total": 99.97,
        "shippingAddress": "123 Maple Street, Austin, TX 78701",
        "trackingNumber": "UPS1234567890",
    },
    "ORD-1002": {
        "orderId": "ORD-1002",
        "customerId": "C001",
        "customerName": "Alice Johnson",
        "customerEmail": "alice@example.com",
        "status": "shipped",
        "orderDate": "2026-09-13",
        "estimatedDelivery": "2026-09-18",
        "items": [
            {"productId": "P002", "name": "Wireless Noise-Cancelling Headphones", "quantity": 1, "price": 129.99},
        ],
        "total": 129.99,
        "shippingAddress": "123 Maple Street, Austin, TX 78701",
        "trackingNumber": "FDX9876543210",
    },
}


def _response(status, body):
    return {
        "statusCode": status,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }


def list_orders(event):
    """GET /orders?customerId=C001"""
    # API Gateway sends null when there are no query parameters.
    params = event.get("queryStringParameters") or {}
    customer_id = params.get("customerId", "").strip().upper()
    if not customer_id:
        return _response(400, {"error": "customerId is required"})

    orders = [o for o in _ORDERS.values() if o["customerId"] == customer_id]
    return _response(200, {"orders": orders, "count": len(orders)})


# (HTTP method, API Gateway resource) -> function
_ROUTES = {
    ("GET", "/orders"): list_orders,
}


def lambda_handler(event, context):
    """Route API Gateway (Lambda proxy integration) requests."""
    method, resource = event.get("httpMethod"), event.get("resource")
    logger.info("%s %s", method, resource)

    route = _ROUTES.get((method, resource))
    if not route:
        return _response(404, {"error": f"No route for {method} {resource}"})
    return route(event)
