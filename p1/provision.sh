#!/usr/bin/env bash
set -e

ROLE="$1" # server or agent

install -D -m 644 /tmp/k3s-config.yaml /etc/rancher/k3s/config.yaml

mkdir -p /etc/rancher/k3s/config.yaml.d
echo "node-ip: $NODE_IP" > /etc/rancher/k3s/config.yaml.d/10-node.yaml
if [ "$ROLE" = "agent" ]; then
    echo "server: https://$SERVER_IP:6443" >> /etc/rancher/k3s/config.yaml.d/10-node.yaml
fi

case "$ROLE" in
    server)
        curl -fsSL https://get.k3s.io | sh -s - server
        echo "alias k=kubectl" > /etc/profile.d/k.sh
        ;;
    agent)
        curl -fsSL https://get.k3s.io | INSTALL_K3S_SKIP_START=true sh -s - agent
        systemctl start --no-block k3s-agent
        for i in $(seq 1 120); do
            if systemctl is-active --quiet k3s-agent; then
                echo "k3s-agent joined successfully $SERVER_IP after $((i*5))s"
                exit 0
            fi
            [ $((i % 6)) -eq 0 ] && echo "Waiting for k3s-agent... ($((i*5))s)"
            sleep 5
        done
        echo "ERROR: k3s-agent did not join within 600s. May still join in background." >&2
        echo "Check with: vagrant ssh into the server and run 'kubectl get nodes'" >&2
        exit 1
        ;;
esac
