.DEFAULT_GOAL := help
.PHONY: help up status

SERVER_NAME = yusengokS

help: ## Show this help
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  make %-14s %s\n", $$1, $$2}'

up: ## Create and prevision VM
	vagrant up

status: ## Show VM states
	vagrant status
