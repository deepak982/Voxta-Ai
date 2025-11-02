from fastapi import FastAPI
from app.routes import ai_routes

app = FastAPI(title="Voxta AI Backend")

# Include routers
app.include_router(ai_routes.router)

@app.get("/")
def root():
    return {"message": "Voxta AI Backend Running"}
