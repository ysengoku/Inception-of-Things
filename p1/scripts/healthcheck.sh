#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."   # p1/, where the Vagrantfile is

SERVER="${USER}S"
WORKER="${USER}SW"
SERVER_IP="192.168.56.110"
WORKER_IP="192.168.56.111"

pass=0
fail=0

# check "description" command [args...]
check() {
    local desc=$1; shift
    local out
    if out=$("$@" 2>&1); then
        echo "✅ $desc"
        pass=$((pass + 1))
    else
        echo "❌ $desc"
        [ -n "$out" ] && echo "$out" | tail -5 | sed 's/^/     /'
        fail=$((fail + 1))
    fi
}

# on VM "command": run a command inside a VM
on() { local vm=$1; shift; vagrant ssh "$vm" -c "$*"; }

# node name in Kubernetes = hostname in lowercase
node_ip() {
    echo "kubectl get node ${1,,} -o jsonpath='{.status.addresses[?(@.type==\"InternalIP\")].address}'"
}

echo "== VMs"
for vm in "$SERVER" "$WORKER"; do
    check "$vm is running" \
        bash -c "vagrant status $vm --machine-readable | grep -q ',state,running'"
done

echo "== Network"
for pair in "$SERVER:$SERVER_IP" "$WORKER:$WORKER_IP"; do
    vm=${pair%%:*}; ip=${pair#*:}
    check "$vm has $ip on enp0s8" on "$vm" "ip -br addr show enp0s8 | grep -q '$ip/'"
    check "$vm has a single default route, via NAT" \
        on "$vm" "test \$(ip route | grep -c '^default') -eq 1 && ip route | grep -q '^default via 10.0.2.2'"
done
check "$WORKER can reach the API server" \
    on "$WORKER" "curl -sk --max-time 5 https://$SERVER_IP:6443/ping | grep -qx pong"

echo "== k3s"
check "k3s is active on $SERVER" \
    on "$SERVER" "systemctl is-active --quiet k3s"

check "k3s-agent is active on $WORKER" \
    on "$WORKER" "systemctl is-active --quiet k3s-agent"

check "2 nodes in the cluster" \
    on "$SERVER" "test \$(kubectl get nodes --no-headers | wc -l) -eq 2"

check "all nodes Ready" \
    on "$SERVER" "kubectl wait --for=condition=Ready node --all --timeout=60s"

check "$SERVER InternalIP is $SERVER_IP" \
    on "$SERVER" "$(node_ip "$SERVER") | grep -qx $SERVER_IP"

check "$WORKER InternalIP is $WORKER_IP" \
    on "$SERVER" "$(node_ip "$WORKER") | grep -qx $WORKER_IP"

check "kubectl works without permission warning" \
    on "$SERVER" "! kubectl get nodes 2>&1 | grep -q 'permission denied'"

check "all pods Running or Completed" \
    on "$SERVER" "! kubectl get pods -A --no-headers | grep -vE 'Running|Completed'"

echo "== Server memory (info)" \
    on "$SERVER" "free -m | sed -n '1,3p'; uptime"

echo
echo "Result: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
