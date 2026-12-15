import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def lambda_handler(event, context):
    """Return a greeting. Expects an event like {"name": "Aria"}."""
    logger.info("Invoked with keys: %s", sorted(event))
    name = event.get("name", "world")
    return {"message": f"Hello, {name}!"}
