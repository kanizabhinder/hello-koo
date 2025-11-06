IMAGE_NAME := hello-koo-app
CONTAINER_NAME := hello_container
PORT_VM := 8080
PORT_CONTAINER := 5000

build:
	docker build -t $(IMAGE_NAME) .

run: stop
	docker run -d -p $(PORT_VM):$(PORT_CONTAINER) --name $(CONTAINER_NAME) $(IMAGE_NAME)

stop:
	@docker stop $(CONTAINER_NAME) > /dev/null 2>&1 || true
	@docker rm $(CONTAINER_NAME) > /dev/null 2>&1 || true

test:
	@echo "Testing / endpoint..."
	curl http://localhost:$(PORT_VM)/
	@echo "\nTesting /healthz endpoint..."
	curl http://localhost:$(PORT_VM)/healthz
	@echo "\nTests finished."

.PHONY: build run stop test
