#!/bin/bash

export TF_VAR_ssh_key="$(cat ~/.ssh/id_rsa.pub)"

dotenvx run -f ../.env -fk ../.env.keys -- terraform state list

# vers
dotenvx run -f ../.env -fk ../.env.keys -- terraform state showmodule.vwan.data.http.image_versions