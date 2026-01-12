FROM python:3.9-slim-bullseye

# Disable warnings about not having a TTY
ARG DEBIAN_FRONTEND=noninteractive

# Disable debconf warnings
ARG DEBCONF_NOWARNINGS="yes"

# Upgrade pip
RUN pip install --upgrade pip

# Install platformio toolchain / framework and pyyaml
RUN pip install -U platformio PyYaml

# Upgrade platformio using development version / branch
RUN pio upgrade --dev

# Set working directory
WORKDIR /code

# Set volumes / mount points that we are using
VOLUME /code /root/.platformio

# Add system deps required to build and run the native simulator
# (SDL2, SDL2_net, GLM, OpenGL libraries and basic build tools).
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
	 build-essential \
	 git \
	 wget \
	 pkg-config \
	 libsdl2-dev \
	 libsdl2-net-dev \
	 libglm-dev \
	 libgl1-mesa-dev \
	 libglu1-mesa-dev \
	 libx11-dev \
	 libxrandr-dev \
	 libxi-dev \
	 libxinerama-dev \
	 libxcursor-dev \
	 ca-certificates \
 && rm -rf /var/lib/apt/lists/*

ENV PATH /code/buildroot/bin/:/code/buildroot/tests/:${PATH}

CMD ["/bin/bash"]
