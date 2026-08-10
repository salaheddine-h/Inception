NAME = inception
COMPOSE = docker compose -f srcs/docker-compose.yml
DATA = /home/salhali/data

all: up

DATA = /home/salhali/data

up:
	sudo mkdir -p $(DATA)/mariadb_data $(DATA)/wordpress_data $(DATA)/portainer_data
	sudo chown -R 999:999 $(DATA)/mariadb_data
	sudo chown -R $(USER):$(USER) $(DATA)/wordpress_data $(DATA)/portainer_data
	docker compose -f srcs/docker-compose.yml up -d --build

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down -v

fclean:
	$(COMPOSE) down -v --rmi all
	sudo rm -rf $(DATA)

re: fclean up

.PHONY: all up down clean fclean re