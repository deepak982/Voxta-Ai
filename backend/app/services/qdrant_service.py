from qdrant_client import QdrantClient
from app.config import settings

class QdrantService:
    """Qdrant vector database client"""
    def __init__(self):
        self.client = QdrantClient(url=f"http://localhost:{settings.QDRANT_PORT}")

    def upload_vectors(self, collection_name: str, vectors: list):
        return self.client.upsert(collection_name=collection_name, points=vectors)
