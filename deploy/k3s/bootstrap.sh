#!/bin/sh
# Run once on the VPS as root. Installs k3s and prints a kubeconfig
# whose server address is this machine's public IP.
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root on the VPS." >&2
  exit 1
fi
if ! command -v k3s >/dev/null 2>&1; then
  # Apache already serves ports 80 and 443 for oes.com.ng. Do not start Traefik there.
  curl -sfL https://get.k3s.io | sh -s - --disable=traefik
fi
ip="$(curl -fsS --max-time 10 https://ifconfig.me || true)"
if [ -z "$ip" ]; then
  ip="$(hostname -I | awk '{print $1}')"
fi
sed "s/127.0.0.1/${ip}/" /etc/rancher/k3s/k3s.yaml
echo "Apache keeps ports 80 and 443 for oes.com.ng. Tomcat is published on 8080. Open TCP 6443 only to the network that runs Terraform." >&2
