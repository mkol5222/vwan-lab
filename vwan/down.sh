#!/bin/bash

set -euo pipefail

export TF_VAR_ssh_key="$(cat ~/.ssh/id_rsa.pub)"

dotenvx run -f ../.env -fk ../.env.keys -- terraform destroy -auto-approve
