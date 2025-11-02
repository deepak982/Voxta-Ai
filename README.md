# Voxta - AI-Powered Screen Control System

<div align="center">

**An intelligent voice and text-controlled screen automation system that understands natural language commands and executes actions on your computer.**

[![Python](https://img.shields.io/badge/Python-3.12-blue.svg)](https://www.python.org/)
[![React](https://img.shields.io/badge/React-19.1-61DAFB.svg)](https://reactjs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-Latest-009688.svg)](https://fastapi.tiangolo.com/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6.svg)](https://www.typescriptlang.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

</div>

---

## ⚠️ Development Status

> **This project is currently under active development.** The features and goals described in this README represent the vision and future roadmap for Voxta. Many features are planned but not yet fully implemented. Contributions and feedback are welcome!

**Current Status**: Infrastructure Complete (100%) | Core Features In Development (30%)

---

## Overview

Voxta is envisioned to enable users to control their computer through natural language voice or text commands. The goal is to allow commands like:

> **"Open Amazon and search for OnePlus phone"**
> **"Take a screenshot and save it"**
> **"Open my email and read new messages"**

The system will use local AI models (Ollama) for privacy-focused intent recognition, combined with a powerful vector database (Qdrant) for semantic command matching.

### Future Goals & Features

- **Voice & Text Control**: Command your computer using natural language (Planned)
- **Local AI Processing**: Uses Ollama (LLaMA 3.1, Mistral) for privacy (In Progress)
- **Semantic Understanding**: Qdrant vector database for intelligent command matching (In Progress)
- **Task History**: Track all executed commands with detailed analytics (Planned)
- **Multi-User Support**: JWT-based authentication system (In Progress)
- **Screen Automation**: Execute complex multi-step actions automatically (Planned)
- **Modern Tech Stack**: React + TypeScript frontend, FastAPI backend (In Progress)

---

## Architecture

```
┌─────────────────────────────────────────────┐
│         Voxta AI Control System             │
├─────────────────────────────────────────────┤
│  React Frontend (Vite + TypeScript)         │
│  Port 3000                                  │
│  - Voice Input                              │
│  - Command Display                          │
│  - Task History                             │
└─────────────────┬───────────────────────────┘
                  │ HTTP/WebSocket
┌─────────────────▼───────────────────────────┐
│  FastAPI Backend (Python 3.12)              │
│  Port 8000                                  │
│  - AI Intent Processing                     │
│  - Screen Control Logic                     │
│  - User Management                          │
└─────────────────┬───────────────────────────┘
                  │
        ┌─────────┼─────────┬─────────┐
        │         │         │         │
    ┌───▼───┐ ┌──▼───┐ ┌──▼─────┐ ┌─▼──────┐
    │Postgres│ │Redis│ │Qdrant │ │Ollama │
    │:5432  │ │:6379│ │:6333  │ │:11434 │
    └───────┘ └─────┘ └───────┘ └───────┘
```

### Service Architecture

| Service | Description | Port | Technology | Status |
|---------|-------------|------|------------|--------|
| **Frontend** | React web interface with voice input | 3000 | React 19, TypeScript, Vite, Tailwind CSS, Shadcn UI | In Development |
| **Backend** | FastAPI REST API for command processing | 8000 | Python 3.12, FastAPI, SQLAlchemy | In Development |
| **PostgreSQL** | Primary database for users, tasks, history | 5432 | PostgreSQL 15-alpine | Production Ready |
| **Redis** | Cache and session management | 6379 | Redis 7-alpine | Production Ready |
| **Qdrant** | Vector database for semantic search | 6333 | Qdrant latest | Production Ready |
| **Ollama** | Local AI model server (LLaMA, Mistral) | 11434 | Ollama latest | Production Ready |

---

## Project Structure

```
Voxta/
├── frontend/
│   ├── Dockerfile                      # Frontend Docker build
│   └── voxta-frontend/
│       ├── src/
│       │   ├── App.tsx                 # Main React component
│       │   ├── main.tsx                # Entry point
│       │   ├── components/             # React components
│       │   │   └── ui/                 # Shadcn UI components
│       │   │       └── button.tsx
│       │   └── lib/
│       │       └── utils.ts            # Utility functions
│       ├── package.json                # Node dependencies
│       ├── vite.config.ts              # Vite configuration
│       ├── tsconfig.json               # TypeScript config
│       ├── tailwind.config.js          # Tailwind CSS config
│       ├── components.json             # Shadcn config
│       └── .env                        # Frontend environment variables
│
├── backend/
│   ├── Dockerfile                      # Backend Docker build
│   ├── requirements.txt                # Python dependencies
│   ├── env/                            # Python virtual environment
│   └── app/
│       ├── main.py                     # FastAPI application
│       ├── config.py                   # Configuration management
│       ├── database.py                 # Database setup (SQLAlchemy)
│       ├── redis_client.py             # Redis connection
│       ├── models/                     # SQLAlchemy ORM models
│       │   ├── user.py                 # User model
│       │   └── task.py                 # Task model
│       ├── crud/                       # Database CRUD operations
│       │   ├── user_crud.py
│       │   └── task_crud.py
│       ├── routes/                     # API endpoints
│       │   ├── ai_routes.py            # AI/Ollama routes
│       │   ├── user_routes.py          # User management
│       │   └── task_routes.py          # Task management
│       ├── services/                   # Business logic
│       │   ├── ollama_service.py       # Ollama AI integration
│       │   └── qdrant_service.py       # Vector DB integration
│       └── utils/
│           └── security.py             # JWT & password hashing
│
├── database/
│   └── init/
│       └── 01-init.sql                 # PostgreSQL schema & seed data
│
├── docker-compose.yml                  # Docker services orchestration
├── .env                                # Main environment configuration
├── .env.example                        # Environment template
├── .gitignore                          # Git ignore rules
└── README.md                           # This file
```

---

## Prerequisites

Before starting, ensure you have:

- **Docker & Docker Compose** - For running services
- **Node.js 20+** - For frontend development
- **Python 3.12+** - For backend development
- **16GB+ RAM** - Required for running Ollama AI models
- **20GB+ Free Disk Space** - For Docker images and AI models

---

## Quick Start

### 1. Clone the Repository

```bash
cd C:\Users\dk244\Desktop\ai-project\Voxta
```

### 2. Setup Environment Variables

```bash
# Copy the example environment file
cp .env.example .env

# Edit .env with your preferred configuration
# IMPORTANT: Change default passwords before production!
```

**Required environment variables:**

```env
# PostgreSQL
POSTGRES_DB=voxta
POSTGRES_USER=admin
POSTGRES_PASSWORD="YourSecurePassword!123"
POSTGRES_PORT=5432

# Redis
REDIS_PASSWORD="YourRedisPassword!123"
REDIS_PORT=6379

# JWT Secret
JWT_SECRET="YourJWTSecretKey32+Chars"
ACCESS_TOKEN_EXPIRE_MINUTES=30

# Frontend
VITE_API_URL=http://localhost:8000
VITE_OLLAMA_URL=http://localhost:11434
VITE_QDRANT_URL=http://localhost:6333
```

### 3. Start Infrastructure Services

```bash
# Start all Docker services
docker-compose up -d

# Verify all services are running
docker-compose ps
```

**Expected output:**

```
NAME              IMAGE                    STATUS
voxta-postgres    postgres:15-alpine      Up (healthy)
voxta-redis       redis:7-alpine          Up (healthy)
voxta-qdrant      qdrant/qdrant:latest    Up (healthy)
voxta-ollama      ollama/ollama:latest    Up
```

### 4. Download AI Models

```bash
# Download LLaMA 3.1 8B model (recommended, ~5GB)
docker exec -it voxta-ollama ollama pull llama3.1:8b

# OR download Mistral 7B (faster, less RAM, ~4GB)
docker exec -it voxta-ollama ollama pull mistral:7b

# Verify models are installed
docker exec -it voxta-ollama ollama list
```

### 5. Setup Backend

```bash
cd backend

# Create virtual environment
python -m venv env

# Activate virtual environment
# On Windows:
env\Scripts\activate
# On Linux/Mac:
source env/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run the backend server
cd app
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

**Backend will be available at:** `http://localhost:8000`
**API Documentation:** `http://localhost:8000/docs`

### 6. Setup Frontend

```bash
cd frontend/voxta-frontend

# Install dependencies
npm install
# OR
yarn install

# Start development server
npm run dev
# OR
yarn dev
```

**Frontend will be available at:** `http://localhost:3000`

---

## Development

### Backend Development

```bash
cd backend

# Activate virtual environment
env\Scripts\activate  # Windows
source env/bin/activate  # Linux/Mac

# Run with auto-reload
cd app
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Run tests (when implemented)
pytest

# Format code
black .
isort .
```

### Frontend Development

```bash
cd frontend/voxta-frontend

# Start dev server with hot reload
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Lint code
npm run lint

# Type check
npm run type-check
```

### Database Management

```bash
# Connect to PostgreSQL
docker exec -it voxta-postgres psql -U admin -d voxta

# Inside psql:
\dt              # List all tables
\d users         # Describe users table
SELECT * FROM users LIMIT 10;
\q               # Exit

# Backup database
docker exec voxta-postgres pg_dump -U admin voxta > backup_$(date +%Y%m%d).sql

# Restore database
docker exec -i voxta-postgres psql -U admin voxta < backup_20250103.sql
```

### Redis Management

```bash
# Connect to Redis
docker exec -it voxta-redis redis-cli -a "YourRedisPassword!123"

# Inside redis-cli:
PING             # Test connection
KEYS *           # List all keys
GET key_name     # Get value
FLUSHALL         # Clear all data (WARNING: deletes everything!)
EXIT
```

### Qdrant Management

```bash
# Access Qdrant web UI
# Open: http://localhost:6333/dashboard

# Check collections via API
curl http://localhost:6333/collections
```

---

## API Endpoints

### AI Routes

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/ai/generate` | Generate AI response from Ollama |

### User Routes (Planned)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/users/register` | Register new user |
| POST | `/users/login` | Login and get JWT token |
| GET | `/users/me` | Get current user info |

### Task Routes (Planned)

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/tasks/create` | Create new task |
| GET | `/tasks/list` | List all tasks |
| GET | `/tasks/{task_id}` | Get task details |
| PUT | `/tasks/{task_id}/status` | Update task status |

---

## Technology Stack

### Frontend

- **React 19.1** - UI library with latest features
- **TypeScript 5.9** - Type-safe JavaScript
- **Vite 7.1** - Lightning-fast build tool
- **Tailwind CSS 4.1** - Utility-first CSS framework
- **Shadcn UI** - Beautiful, accessible component library
- **Lucide React** - Icon library
- **Radix UI** - Headless UI primitives

### Backend

- **Python 3.12** - Latest Python with performance improvements
- **FastAPI** - Modern, fast web framework
- **SQLAlchemy** - Powerful ORM for database operations
- **Pydantic** - Data validation using Python type annotations
- **Uvicorn** - Lightning-fast ASGI server
- **Psycopg2** - PostgreSQL adapter
- **Redis-py** - Redis client
- **Qdrant Client** - Vector database client
- **httpx** - Async HTTP client for Ollama
- **Passlib** - Password hashing
- **Python-JOSE** - JWT token handling

### Infrastructure

- **Docker** - Containerization platform
- **Docker Compose** - Multi-container orchestration
- **PostgreSQL 15** - Robust relational database
- **Redis 7** - In-memory data store
- **Qdrant** - Vector similarity search engine
- **Ollama** - Local LLM inference server

---

## Database Schema

### Tables

#### `users`
- `id` (UUID, Primary Key)
- `email` (VARCHAR, Unique)
- `username` (VARCHAR, Unique)
- `password_hash` (VARCHAR)
- `created_at` (TIMESTAMP)
- `updated_at` (TIMESTAMP)

#### `tasks`
- `id` (UUID, Primary Key)
- `user_id` (UUID, Foreign Key → users.id)
- `command_text` (TEXT)
- `status` (VARCHAR) - `pending`, `in_progress`, `completed`, `failed`
- `result` (JSONB)
- `created_at` (TIMESTAMP)
- `completed_at` (TIMESTAMP)

#### `command_history`
- `id` (UUID, Primary Key)
- `user_id` (UUID, Foreign Key → users.id)
- `command_text` (TEXT)
- `execution_time_ms` (INTEGER)
- `success` (BOOLEAN)
- `error_message` (TEXT)
- `created_at` (TIMESTAMP)

#### `user_sessions`
- `id` (UUID, Primary Key)
- `user_id` (UUID, Foreign Key → users.id)
- `token` (VARCHAR, Unique)
- `expires_at` (TIMESTAMP)
- `created_at` (TIMESTAMP)

#### `system_logs`
- `id` (UUID, Primary Key)
- `level` (VARCHAR) - `info`, `warning`, `error`
- `message` (TEXT)
- `metadata` (JSONB)
- `created_at` (TIMESTAMP)

---

## Configuration

### Environment Variables

All configuration is managed through `.env` files:

**Root `.env`** - Infrastructure configuration
**`frontend/voxta-frontend/.env`** - Frontend-specific variables
**`backend/.env`** - Backend-specific variables (uses root .env via config.py)

### Docker Volumes

Data persistence is managed through named volumes:

- `voxta-postgres-data` - PostgreSQL database files
- `voxta-redis-data` - Redis persistence files
- `voxta-qdrant-data` - Qdrant vector collections
- `voxta-ollama-data` - Downloaded AI models (~5-10GB per model)

---

## Troubleshooting

### Services Won't Start

```bash
# Check logs for all services
docker-compose logs

# Check specific service
docker-compose logs postgres

# Restart services
docker-compose restart

# Rebuild and restart
docker-compose down
docker-compose up -d --build
```

### Backend Connection Errors

```bash
# Check if PostgreSQL is accessible
docker exec -it voxta-postgres psql -U admin -d voxta -c "SELECT 1;"

# Check if Redis is accessible
docker exec -it voxta-redis redis-cli -a "YourPassword" PING

# Check backend logs
cd backend/app
uvicorn main:app --reload --log-level debug
```

### Ollama Model Issues

```bash
# Check downloaded models
docker exec -it voxta-ollama ollama list

# Test model inference
docker exec -it voxta-ollama ollama run llama3.1:8b "Hello, how are you?"

# Check Ollama logs
docker-compose logs ollama

# Re-download model if corrupted
docker exec -it voxta-ollama ollama rm llama3.1:8b
docker exec -it voxta-ollama ollama pull llama3.1:8b
```

### Frontend Build Errors

```bash
cd frontend/voxta-frontend

# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install

# Clear Vite cache
rm -rf .vite

# Check for TypeScript errors
npm run type-check
```

### Out of Disk Space

```bash
# Check Docker disk usage
docker system df

# Remove unused images
docker image prune -a

# Remove unused volumes (WARNING: DELETES DATA)
docker volume prune

# Clean everything except volumes
docker system prune -a
```

---

## Security

### Important Security Notes

1. **Change Default Passwords** - Update all passwords in `.env` before deployment
2. **Never Commit `.env`** - Already in `.gitignore`, but verify before pushing
3. **Use Strong Passwords** - Minimum 16 characters with special characters
4. **JWT Secret** - Generate a secure random string (32+ characters)
5. **HTTPS in Production** - Use SSL/TLS certificates for production deployments
6. **Firewall Rules** - Restrict database ports (5432, 6379, 6333) to localhost only
7. **Update Dependencies** - Regularly update packages for security patches

### Generate Secure Secrets

```python
# Python
import secrets
print(secrets.token_urlsafe(32))
```

```bash
# Linux/Mac
openssl rand -base64 32
```

```powershell
# Windows PowerShell
[Convert]::ToBase64String([Security.Cryptography.RandomNumberGenerator]::GetBytes(32))
```

---

## System Requirements

### Minimum Requirements
- **CPU**: 4 cores
- **RAM**: 8GB
- **Disk**: 20GB free space
- **OS**: Windows 10/11, Linux, macOS

### Recommended Requirements
- **CPU**: 8+ cores
- **RAM**: 16GB+ (for smooth Ollama operation)
- **Disk**: 50GB+ SSD
- **GPU**: Optional, for faster AI inference

### Ollama Model Requirements

| Model | Size | RAM Required | Speed |
|-------|------|--------------|-------|
| LLaMA 3.1 8B | ~5GB | 8GB | Fast |
| LLaMA 3.1 70B | ~40GB | 48GB | Slow |
| Mistral 7B | ~4GB | 6GB | Very Fast |
| Mistral 8x7B | ~26GB | 32GB | Fast |

---

## Development Status

| Component | Status | Completion |
|-----------|--------|------------|
| Infrastructure | Complete | 100% |
| Database Schema | Complete | 100% |
| Backend API | In Progress | 30% |
| Frontend UI | In Progress | 5% |
| AI Integration | In Progress | 30% |
| Screen Control | Planned | 0% |
| Voice Input | Planned | 0% |
| Authentication | In Progress | 10% |
| Testing | Planned | 0% |
| Documentation | In Progress | 80% |

---

## Roadmap

### Phase 1 - Foundation (Current)
- [x] Docker infrastructure setup
- [x] Database schema design
- [x] Basic backend API structure
- [ ] User authentication implementation
- [ ] Frontend UI components

### Phase 2 - Core Features
- [ ] Voice input integration
- [ ] AI intent recognition pipeline
- [ ] Screen control implementation
- [ ] Command execution system
- [ ] Task history tracking

### Phase 3 - Advanced Features
- [ ] Multi-step command chains
- [ ] Conditional command logic
- [ ] Custom command creation
- [ ] Plugin system for extensions
- [ ] Mobile app integration

### Phase 4 - Polish & Production
- [ ] Comprehensive testing
- [ ] Performance optimization
- [ ] Security hardening
- [ ] Production deployment guides
- [ ] CI/CD pipeline

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

- **Ollama** - For local AI model inference
- **FastAPI** - For the amazing web framework
- **React** - For the powerful UI library
- **Qdrant** - For vector similarity search
- **Shadcn UI** - For beautiful components
- **Docker** - For containerization

---

## Support

For questions, issues, or feature requests:

- **Open an Issue** on GitHub
- **Check Documentation** in this README
- **View Logs**: `docker-compose logs`
- **Verify Services**: `docker-compose ps`

---

<div align="center">

**Built with passion for making computers more accessible through natural language.**

Made with ❤️ by **Deepak Malik**

[GitHub](https://github.com/deepak982/Voxta-Ai) • [Issues](https://github.com/deepak982/Voxta-Ai/issues) • [Discussions](https://github.com/deepak982/Voxta-Ai/discussions)

</div>
