#!/bin/bash

set -euo pipefail

# if no ~/.ssh/id_rsa.pub, generate one
if [ ! -f ~/.ssh/id_rsa.pub ]; then
    echo "No SSH key found. Generating a new SSH key pair..."
    ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
    echo "SSH key pair generated at ~/.ssh/id_rsa and ~/.ssh/id_rsa.pub"
else
    echo "SSH key already exists at ~/.ssh/id_rsa.pub. Skipping SSH key generation."
fi

export TF_VAR_ssh_key="$(cat ~/.ssh/id_rsa.pub)"

dotenvx run -f ../.env -fk ../.env.keys -- terraform init

dotenvx run -f ../.env -fk ../.env.keys -- terraform apply -auto-approve
