login: sp-login
sp-login:
	./scripts/sp-login.sh

.PHONY: sp-login vwan vwan-down
vwan:
	(cd ./vwan && ./up.sh)
vwan-down:
	(cd ./vwan && ./down.sh)