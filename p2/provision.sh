#!/usr/bin/env bash
set -e

install -D -m 644 confs/server.yaml /etc/rancher/k3s/config.yaml

mkdir -p /etc/rancher/k3s/config.yaml.d
echo "node-ip: $NODE_IP" > /etc/rancher/k3s/config.yaml.d/10-node.yaml

curl -fsSL https://get.k3s.io | sh -s - server
echo "alias k=kubectl" > /etc/profile.d/k.sh
;;
