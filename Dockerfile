FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    git \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs

RUN npm install -g n8n

RUN apt-get update && apt-get install -y blender

RUN pip3 install torch torchvision \
    diffusers \
    transformers \
    accelerate

EXPOSE 5678

CMD ["n8n", "start"]