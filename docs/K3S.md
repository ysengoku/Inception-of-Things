# k3s

## k3s Server

## k3s Agent

| | **Server** (controller) | **Agent** (worker) |
|---|---|---|
| Role | Manages the cluster and decides what runs where | Runs the pods the server assigns to it |
| Main components | API server, scheduler, controller manager, datastore (SQLite by default) | None of those |
| Components on both | kubelet, containerd, kube-proxy, flannel | kubelet, containerd, kube-proxy, flannel |
| Runs pods? | Yes, by default | Yes |
| `kubectl` works? | Yes, with `/etc/rancher/k3s/k3s.yaml` | No, since there's no API server on it |
| Port | Listens on **6443** (Kubernetes API) | Connects out to the server's 6443 |
| systemd service | `k3s` | `k3s-agent` |
| Can exist alone? | Yes, as a one-node cluster | No, it needs a server to join |
