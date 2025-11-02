from fastapi import APIRouter
from app.services.ollama_service import OllamaService
from pydantic import BaseModel

router = APIRouter(prefix="/ai", tags=["AI"])

class AIRequest(BaseModel):
    model: str = "llama2:7b"
    prompt: str

ollama_service = OllamaService()

@router.post("/generate")
def generate_text(request: AIRequest):
    """Generate response from Ollama"""
    return ollama_service.generate(model=request.model, prompt=request.prompt)
