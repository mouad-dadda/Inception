COMPOSE      = docker compose
COMPOSE_FILE = srcs/docker-compose.yml
DATA_DIR     = /home/mdadda/data

all: build up

build: setup
	$(COMPOSE) -f $(COMPOSE_FILE) build

up:
	$(COMPOSE) -f $(COMPOSE_FILE) up -d

setup:
	@mkdir -p $(DATA_DIR)/wordpress
	@mkdir -p $(DATA_DIR)/mariadb

restart: down up

down:
	$(COMPOSE) -f $(COMPOSE_FILE) down

logs:
	$(COMPOSE) -f $(COMPOSE_FILE) logs

clean:
	$(COMPOSE) -f $(COMPOSE_FILE) down -v

fclean: clean
	sudo rm -rf $(DATA_DIR)

re: fclean all

.PHONY: all build up down restart logs clean fclean  re setup
