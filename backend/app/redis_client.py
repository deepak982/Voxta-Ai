import redis
from app.config import settings

class RedisClient:
    """Redis client wrapper"""
    def __init__(self):
        self.client = redis.Redis(host="localhost", port=settings.REDIS_PORT, password=settings.REDIS_PASSWORD, decode_responses=True)

    def set_key(self, key: str, value: str, ex: int = None):
        return self.client.set(key, value, ex=ex)

    def get_key(self, key: str):
        return self.client.get(key)
