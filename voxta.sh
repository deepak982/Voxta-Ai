#!/bin/bash
# Voxta Management Script
# Usage: ./voxta.sh [command]

set -e

COMPOSE_FILE="docker-compose.yml"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_header() {
    echo -e "${GREEN}=================================${NC}"
    echo -e "${GREEN}    Voxta AI Control System${NC}"
    echo -e "${GREEN}=================================${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Check if .env exists
check_env() {
    if [ ! -f .env ]; then
        print_warning ".env file not found. Creating from .env.example..."
        cp .env.example .env
        print_warning "Please edit .env file with your passwords before continuing."
        exit 1
    fi
}

# Start services
start() {
    print_header
    check_env
    echo "Starting Voxta services..."
    docker-compose up -d
    print_success "Services started!"
    echo ""
    status
}

# Stop services
stop() {
    print_header
    echo "Stopping Voxta services..."
    docker-compose down
    print_success "Services stopped!"
}

# Restart services
restart() {
    print_header
    echo "Restarting Voxta services..."
    docker-compose restart
    print_success "Services restarted!"
}

# Show status
status() {
    echo "Service Status:"
    echo ""
    docker-compose ps
}

# Show logs
logs() {
    if [ -z "$2" ]; then
        docker-compose logs -f
    else
        docker-compose logs -f "$2"
    fi
}

# Pull Ollama models
setup_models() {
    print_header
    echo "Setting up Ollama AI models..."
    echo ""
    echo "1. LLaMA 3.1 8B (recommended, 8GB RAM)"
    echo "2. Mistral 7B (faster, 6GB RAM)"
    echo ""
    read -p "Select model (1 or 2): " choice

    case $choice in
        1)
            docker exec -it voxta-ollama ollama pull llama3.1:8b
            print_success "LLaMA 3.1 8B downloaded!"
            ;;
        2)
            docker exec -it voxta-ollama ollama pull mistral:7b
            print_success "Mistral 7B downloaded!"
            ;;
        *)
            print_error "Invalid choice"
            exit 1
            ;;
    esac

    echo ""
    echo "Available models:"
    docker exec -it voxta-ollama ollama list
}

# Database backup
backup_db() {
    print_header
    BACKUP_FILE="backup_$(date +%Y%m%d_%H%M%S).sql"
    echo "Creating database backup: $BACKUP_FILE"
    docker exec voxta-postgres pg_dump -U admin voxta > "$BACKUP_FILE"
    print_success "Backup created: $BACKUP_FILE"
}

# Database restore
restore_db() {
    if [ -z "$2" ]; then
        print_error "Usage: $0 restore <backup_file>"
        exit 1
    fi
    print_header
    echo "Restoring database from: $2"
    docker exec -i voxta-postgres psql -U admin voxta < "$2"
    print_success "Database restored!"
}

# Clean up
clean() {
    print_header
    print_warning "This will remove all containers and volumes!"
    read -p "Are you sure? (yes/no): " confirm
    if [ "$confirm" = "yes" ]; then
        docker-compose down -v
        print_success "Cleanup complete!"
    else
        echo "Cancelled."
    fi
}

# Show help
help() {
    print_header
    echo "Usage: $0 [command]"
    echo ""
    echo "Commands:"
    echo "  start          - Start all services"
    echo "  stop           - Stop all services"
    echo "  restart        - Restart all services"
    echo "  status         - Show service status"
    echo "  logs [service] - Show logs (optional: specific service)"
    echo "  models         - Setup Ollama AI models"
    echo "  backup         - Backup PostgreSQL database"
    echo "  restore <file> - Restore database from backup"
    echo "  clean          - Remove all containers and volumes"
    echo "  help           - Show this help"
    echo ""
    echo "Examples:"
    echo "  $0 start"
    echo "  $0 logs postgres"
    echo "  $0 restore backup_20240101_120000.sql"
}

# Main
case "${1:-help}" in
    start)
        start
        ;;
    stop)
        stop
        ;;
    restart)
        restart
        ;;
    status)
        print_header
        status
        ;;
    logs)
        logs "$@"
        ;;
    models)
        setup_models
        ;;
    backup)
        backup_db
        ;;
    restore)
        restore_db "$@"
        ;;
    clean)
        clean
        ;;
    help|*)
        help
        ;;
esac
