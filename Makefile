# Nom du projet Docker
PROJECT_NAME := spyrit-demo

# Chemin vers le fichier docker-compose
DOCKER_COMPOSE_FILE := Docker/docker-compose.yml

# Commande de base Docker Compose
COMPOSE_CMD := docker compose -f $(DOCKER_COMPOSE_FILE) --project-name $(PROJECT_NAME)

# Afficher l'aide et la liste des commandes disponibles
help:
	@echo "Commandes disponibles pour le projet spyrit-demo :"
	@echo ""
	@echo "  make up          Lance les conteneurs du projet en mode détaché."
	@echo "  make down        Arrête et supprime les conteneurs."
	@echo "  make build       Reconstruit les images Docker des services."
	@echo "  make restart     Redémarre tous les services."
	@echo "  make status      Affiche l'état de tous les conteneurs."
	@echo "  make logs        Affiche les logs de tous les conteneurs en temps réel."
	@echo "  make composer    Exécute une commande Composer dans le conteneur PHP (ex: make composer install)."
	@echo "  make php-exec    Exécute une commande shell dans le conteneur PHP (ex: make php-exec "bin/console")."
	@echo "  make help        Affiche ce message d'aide."

# Démarrage des services en arrière-plan
up:
	@echo "Lancement des conteneurs..."
	$(COMPOSE_CMD) up -d

# Arrêt et suppression des conteneurs
down:
	@echo "Arrêt et suppression des conteneurs..."
	$(COMPOSE_CMD) down

# Reconstruire les images des services (utile après avoir modifié un Dockerfile)
build:
	@echo "Reconstruction des images..."
	$(COMPOSE_CMD) build

# Redémarrage complet des services
restart: down up

# Afficher l'état des conteneurs
status:
	@echo "État des conteneurs du projet $(PROJECT_NAME):"
	$(COMPOSE_CMD) ps

# Afficher les logs en temps réel de tous les services
logs:
	@echo "Affichage des logs..."
	$(COMPOSE_CMD) logs -f

# Exécuter une commande dans le conteneur PHP (par exemple, "make composer install")
php-exec:
	@echo "Exécution de la commande dans le conteneur PHP..."
	(COMPOSE_CMD) exec php bash -c "eval \"@"" --

# Alias pour exécuter Composer
composer: php-exec
	$(MAKE) php-exec eval "composer $(filter-out @,(MAKECMDGOALS))"

.PHONY: up down build restart status logs php-exec composer help