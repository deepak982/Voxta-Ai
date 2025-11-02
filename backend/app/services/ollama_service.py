import requests
from app.config import Settings
from typing import Any, Dict

settings = Settings()

class OllamaService:
    """Service class for interacting with Ollama local model server."""

    def __init__(self, host: str = "http://localhost", port: int = None):
        self.port = port or settings.OLLAMA_PORT
        self.url = f"{host}:{self.port}/api/generate"

    def generate(self, model: str, prompt: str, stream: bool = False) -> Dict[str, Any]:
        """
        Generate text using Ollama model.

        Args:
            model (str): The model name (e.g., 'llama2:7b')
            prompt (str): The prompt to send to the model
            stream (bool, optional): Whether to stream the response. Defaults to False.

        Returns:
            dict: JSON response from Ollama
        """
        payload = {
            "model": model,
            "prompt": prompt,
            "stream": stream
        }
        response = requests.post(self.url, json=payload)
        response.raise_for_status()
        return response.json()
