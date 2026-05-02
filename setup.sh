#!/bin/bash

echo "Installing Blender..."
apt-get update && apt-get install -y blender

echo "Installing LTX Video 2.3..."
pip3 install torch torchvision --index-url https://download.pytorch.org/whl/cu118
pip3 install diffusers transformers accelerate
pip3 install huggingface_hub

python3 -c "
from huggingface_hub import snapshot_download
snapshot_download('Lightricks/LTX-Video', local_dir='/workspace/models/ltx')
"

echo "All done! Everything is ready 🎉"