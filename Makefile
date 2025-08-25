# Makefile for Dockerized FastAPI project

IMAGE_NAME=mi-recetario
CONTAINER_NAME=mi-recetario-container

.PHONY: build run stop rm re logs clean

build:
	@echo "Building Docker image..."
	@docker build -t $(IMAGE_NAME) .

run:
	@echo "Running Docker container..."
	@docker run -d --name $(CONTAINER_NAME) -p 8000:8000 $(IMAGE_NAME)

stop:
	@echo "Stopping Docker container..."
	@docker stop $(CONTAINER_NAME)

rm:
	@echo "Removing Docker container..."
	@docker rm $(CONTAINER_NAME)

re: stop rm
	@$(MAKE) run

logs:
	@echo "Showing container logs..."
	@docker logs -f $(CONTAINER_NAME)

clean:
	@echo "Removing Docker image..."
	@docker rmi $(IMAGE_NAME)
