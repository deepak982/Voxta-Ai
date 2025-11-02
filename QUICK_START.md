# Voxta - Quick Start Guide

## 1. Initial Setup (First Time Only)

```bash
# Navigate to Voxta directory
cd Voxta

# Create environment file
copy .env.example .env    # Windows
# OR
cp .env.example .env      # Linux/Mac

# Edit .env and change passwords (IMPORTANT!)
```

## 2. Start Services

### Windows
```bash
voxta.bat start
```

### Linux/Mac
```bash
chmod +x voxta.sh
./voxta.sh start
```

### Manual (Any OS)
```bash
docker-compose up -d
```

## 3. Download AI Models

```bash
# Windows
voxta.bat models

# Linux/Mac
./voxta.sh models

# Manual
docker exec -it voxta-ollama ollama pull llama3.1:8b
```

## 4. Verify Everything Works

```bash
# Check status
docker-compose ps

# Should see all services running:
# ✓ voxta-postgres (healthy)
# ✓ voxta-redis (healthy)
# ✓ voxta-qdrant (healthy)
# ✓ voxta-ollama (running)
```

## 5. Access Services

| Service | URL | Credentials |
|---------|-----|-------------|
| PostgreSQL | `localhost:5432` | User: admin, DB: voxta |
| Redis | `localhost:6379` | Password from .env |
| Qdrant | `http://localhost:6333` | No auth (dev mode) |
| Ollama | `http://localhost:11434` | No auth |

## Common Commands

```bash
# Start services
voxta.bat start          # Windows
./voxta.sh start         # Linux/Mac

# Stop services
voxta.bat stop           # Windows
./voxta.sh stop          # Linux/Mac

# View logs
voxta.bat logs           # Windows
./voxta.sh logs          # Linux/Mac

# Backup database
voxta.bat backup         # Windows
./voxta.sh backup        # Linux/Mac
```

## Test Connections

### PostgreSQL
```bash
docker exec -it voxta-postgres psql -U admin -d voxta
# In psql: \dt (list tables), \q (quit)
```

### Redis
```bash
docker exec -it voxta-redis redis-cli -a redis_secure_password
# In redis-cli: PING (should return PONG), EXIT
```

### Qdrant
```bash
curl http://localhost:6333/healthz
# Should return: OK
```

### Ollama
```bash
curl http://localhost:11434/api/tags
# Should list installed models
```

## Troubleshooting

### Services won't start?
```bash
# Check logs
docker-compose logs

# Clean and restart
docker-compose down
docker-compose up -d
```

### Out of memory?
- Ollama needs 8GB RAM minimum
- Close other applications
- Or use `mistral:7b` instead of `llama3.1:8b`

### Port already in use?
Edit `.env` and change port numbers

## Next Steps

1. ✅ Services running
2. ✅ Models downloaded
3. → Build backend API (FastAPI)
4. → Build frontend (React)
5. → Test voice commands
6. → Deploy!

## Need Help?

- Read full documentation: `README.md`
- Check design document: `../ai_screen_control_system_design.md`
- View logs: `voxta.bat logs` or `./voxta.sh logs`

---

**Ready to build something amazing!** 🚀
