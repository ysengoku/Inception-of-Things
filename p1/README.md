# Part 1: K3s and Vagrant

In this part, we create a small Kubernetes cluster with two Fedora virtual machines (a server and an agent), managed by Vagrant.

## K3s Server and Agent

K3s is a lightweight **Kubernetes** (an open-source system that runs and manages containers across a cluster of machines) distribution packaged as a single binary, designed for machines with few resources.

It provides two types of node:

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

## Vagrant

Vagrant is a tool that creates and configures virtual machines from a single file, the `Vagrantfile`.

## Requirements

### Networking

## Usage

```bash
# Start VMs
vagrant up

# Show VMs status
vagrant status

# Stop VMs
vagrant halt

# Destroy VMs
vagrant destroy -f
```

```bash
# Connect to VM
vagrant ssh <machine_name> # machine_name is login followed by S or SW

# In server
kubectl get nodes -o wide
# or with shortcut for kubectl 'k get nodes'

# In both VMs
ip a show enp0s8
```

## Testing
