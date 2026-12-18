# Part 2: K3s and three simple applications

## Ingress

An Ingress is a set of routing rules for HTTP traffic coming into the cluster, similar to virtual hosts in an nginx config (`server_name`). One entry point (port 80) sends each request to the right app, based on its `Host` header.

So several apps can share one IP and one port, and all the routing stays in a single YAML file.

An Ingress only describes the rules. An Ingress controller receives the traffic and applies them. K3s installs Traefik as its controller by default.

## Usage

## Testing

### Open the apps from the host browser (no sudo required)

The apps run in a VM inside the dev VM, so the host cannot reach '192.168.56.110' directly. An SSH tunnel forwards host port 8080 to the ingress.

1. Start the tunnel on the host,  Keep it running.
   ```bash
   # From the dev VM folder (`42-dev-env-setup/vm`)
   make tunnel
   
   # vagrant ssh -- -N -L 8080:192.168.56.110:80
   ```

2. Open a Goole Chrome browser that resolves the app hosts to `127.0.0.1`. This avoids editing `/etc/hosts`, which needs sudo.

    ```bash
    google-chrome --user-data-dir=/tmp/chrome-iot --host-resolver-rules="MAP *.com 127.0.0.1"
    ```

3. Open
    - http://app1.com:8080 → app1
    - http://app2.com:8080 → app2
    - http://localhost:8080 → app3 (default)
