# Name of the service in docker-compose
SERVICE=spark

# ----------------------------
# Check and start Colima
# ----------------------------
.PHONY: colima
colima:
	@command -v colima >/dev/null 2>&1 || { echo "Colima not found, installing..."; brew install colima; }
	@echo "Colima already installed"
	@colima status >/dev/null 2>&1 || { echo "Starting Colima..."; colima start --cpu 4 --memory 8; }
	@echo "Colima running"

# ----------------------------
# Build and start container
# ----------------------------
.PHONY: up
up: colima
	docker-compose up --build

# ----------------------------
# Just start container
# ----------------------------
.PHONY: start
start: colima
	docker-compose up

# ----------------------------
# Stop container
# ----------------------------
.PHONY: down
down:
	docker-compose down

# ----------------------------
# Clean container and images
# ----------------------------
.PHONY: clean
clean:
	docker-compose down --rmi all --volumes --remove-orphans

# ----------------------------
# Logs of container
# ----------------------------
.PHONY: logs
logs:
	docker-compose logs -f

# ----------------------------
# all (build + up)
# ----------------------------
.PHONY: all
all: clean up