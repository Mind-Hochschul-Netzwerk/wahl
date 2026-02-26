include .env

check-traefik:
ifeq (,$(shell docker ps -f name=^traefik$$ -q))
	$(error docker container traefik is not running)
endif

.env:
	$(error file .env is missing, see .env.sample)

dev: .env check-traefik
	@echo "Starting DEV Server"
	docker compose up -d --force-recreate --remove-orphans


.PHONY: check-traefik, dev


