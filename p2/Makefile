.DEFAULT_GOAL := help
.PHONY: help up status get-all ingress ssh app app1 app2 app3 provision stop destroy re

SERVER_NAME = yusengokS
SERVER_IP = 192.168.56.110

help: ## Show this help
	@grep -E '^[a-z0-9-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  make %-14s %s\n", $$1, $$2}'

up: ## Create and prevision VM
	vagrant up

status: ## Show VM states
	vagrant status

get-all: ## List all resources in the default namespace
	vagrant ssh -c "kubectl get all"

ingress: ## Show ingress rules
	vagrant ssh -c "kubectl get ingress"

ssh: ## SSH into the server
	vagrant ssh

app: ## Curl without Host header (default app)
	vagrant ssh -c "curl $(SERVER_IP)"

app1: ## Curl app1.com
	vagrant ssh -c 'curl -H "Host:app1.com" $(SERVER_IP)'

app2: ## Curl app2.com
	vagrant ssh -c 'curl -H "Host:app2.com" $(SERVER_IP)'

app3: ## Curl app3.com
	vagrant ssh -c 'curl -H "Host:app3.com" $(SERVER_IP)'

provision: ## Re-run provisioning on existing VMs
	vagrant provision

stop: ## Halt VM
	vagrant halt

destroy: ## Destroy VM
	vagrant destroy -f

re: ## Destroy and recreate everything
	$(MAKE) destroy
	$(MAKE) up
