IMAGE := marlin-dev
DOCKERFILE := docker/Dockerfile
PWD := $(shell pwd)

.PHONY: docker-build docker-build-sim docker-run-sim docker-run-sim-headless docker-test docker-shell

docker-build:
	docker build -t $(IMAGE) -f $(DOCKERFILE) .

docker-build-sim:
	docker run --rm -v "$(PWD):/code" -v platformio-cache:/root/.platformio $(IMAGE) /bin/bash -lc "platformio run -e simulator_linux_debug"

docker-run-sim:
	# Run simulator with GUI. On Windows set DISPLAY appropriately (see docker/README.md)
	docker run --rm -it \
		-e DISPLAY=host.docker.internal:0 \
		-v "$(PWD):/code" -v platformio-cache:/root/.platformio \
		$(IMAGE) /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"

docker-run-sim-headless:
	# Run simulator headless (SDL dummy video driver)
	docker run --rm -v "$(PWD):/code" -v platformio-cache:/root/.platformio \
		-e SDL_VIDEODRIVER=dummy \
		$(IMAGE) /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"

docker-test:
	docker run --rm -v "$(PWD):/code" -v platformio-cache:/root/.platformio $(IMAGE) /bin/bash -lc "platformio run -t test-marlin"

docker-shell:
	docker run --rm -it -v "$(PWD):/code" -v platformio-cache:/root/.platformio $(IMAGE) /bin/bash
