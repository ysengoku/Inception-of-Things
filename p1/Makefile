.DEFAULT_GOAL := help
.PHONY: help up status nodes check ssh-server ssh-worker provision stop destroy clean re

SERVER_NAME = yusengokS
WORKER_NAME = yusengokSW

help: ## Show this help
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  make %-14s %s\n", $$1, $$2}'

up: ## Create and prevision both VMs
	vagrant up

status: ## Show VM states
	vagrant status

nodes: ## List cluster nodes
	vagrant ssh $(SERVER_NAME) -c "kubectl get nodes -o wide"

# k3s installs the Gateway API resource definitions by default, using a one-off Helm job.
# Completed means it's done. p1 doesn't use them.
pods: ## List all pods
	vagrant ssh $(SERVER_NAME) -c "kubectl get pods -A"

check: ## Run the full health check
	./scripts/healthcheck.ssh

ssh-server: ## SSH into the server
	vagrant ssh $(SERVER_NAME)

ssh-worker: ## SSH into the worker
	vagrant ssh $(WORKER_NAME)

provision: ## Re-run provisioning on existing VMs
	vagrant provision

stop: ## Halt both VMs
	vagrant halt

destroy: ## Destroy both VMs
	vagrant destroy -f

clean: destroy ## Delete VMs and the generated k3s token
	rm -f .k3s-token

re: ## Destroy and recreate everything
	$(MAKE) destroy
	$(MAKE) up
