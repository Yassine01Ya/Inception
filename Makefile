GREEN = \033[1;32m
RESET = \033[0m

build:
	@echo "$(GREEN)Creating data directories...$(RESET)"
	@sudo mkdir -p /home/yafilali/data/mariadb
	@sudo mkdir -p /home/yafilali/data/wordpress
	@echo "$(GREEN)Building containers ...$(RESET)"
	@docker compose -f srcs/docker-compose.yml build --no-cache

up:
	@echo "$(GREEN)Starting services...$(RESET)"
	@docker compose -f srcs/docker-compose.yml up -d

down:
	@echo "$(GREEN)Stopping containers...$(RESET)"
	@docker compose -f srcs/docker-compose.yml down -v

volumes:
	@echo "$(GREEN)Listing volumes...$(RESET)"
	@docker compose -f srcs/docker-compose.yml volumes

images:
	@echo "$(GREEN)Listing images...$(RESET)"
	@docker compose -f srcs/docker-compose.yml images

network:
	@echo "$(GREEN)Inspecting network...$(RESET)"
	@docker inspect inception

ps:
	@echo "$(GREEN)Listing containers...$(RESET)"
	@docker ps -a 
	@echo "-------------"
	@docker images -a 
	@echo "-------------"
	@docker volume ls 
	@echo "-------------"
	@docker network ls

logs:
	@echo "$(GREEN)Viewing logs...$(RESET)"
	@echo "Mariadb Logs:"
	@docker logs mariadb
	@echo "Wordpress Logs:"
	@docker logs wordpress
	@echo "nginx Logs:"
	@docker logs nginx

remove:
	@echo "$(GREEN)Removing containers and cleaning system...$(RESET)"
	@docker system prune --all --volumes -f
	@sudo rm -rf /home/yafilali/data

re:
	@echo "$(GREEN)Stopping containers...$(RESET)"
	@docker compose -f srcs/docker-compose.yml down -v
	@echo "$(GREEN)Cleaning system...$(RESET)"
	@docker system prune --all --volumes -f
	@sudo rm -rf /home/yafilali/data
	@echo "$(GREEN)Creating data directories...$(RESET)"
	@sudo mkdir -p /home/yafilali/data/mariadb
	@sudo mkdir -p /home/yafilali/data/wordpress
	@echo "$(GREEN)Building containers...$(RESET)"
	@docker compose -f srcs/docker-compose.yml build --no-cache
	@echo "$(GREEN)Starting services...$(RESET)"
	@docker compose -f srcs/docker-compose.yml up -d
	@echo "$(GREEN)Rebuild completed! Check status with: make status$(RESET)"

status:
	@echo "$(GREEN)Checking status...$(RESET)"
	@echo "$(GREEN)Listing containers...$(RESET)"
	@docker ps -a 
	@echo "-------------"
	@docker images -a 
	@echo "-------------"
	@docker volume ls 
	@echo "-------------"
	@docker network ls
	@echo "$(GREEN)Viewing logs...$(RESET)"
	@echo "Mariadb Logs:"
	@docker logs mariadb
	@echo "Wordpress Logs:"
	@docker logs wordpress
	@echo "nginx Logs:"
	@docker logs nginx

restart:
	@echo "$(GREEN)Restarting services...$(RESET)"
	@echo "$(GREEN)Stopping containers...$(RESET)"
	@docker compose -f srcs/docker-compose.yml down -v
	@echo "$(GREEN)Starting services...$(RESET)"
	@docker compose -f srcs/docker-compose.yml up -d