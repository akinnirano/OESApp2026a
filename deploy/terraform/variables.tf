variable "kubeconfig_path" {
  description = "Path to the k3s kubeconfig. The server address must be reachable from the machine running Terraform."
  type        = string
}

variable "image" {
  description = "GHCR image to run, including the tag. Example: ghcr.io/owner/oes:abc123."
  type        = string
}

variable "public_ip" {
  description = "Public IPv4 address of the VPS. The NodePort URL is built from this address."
  type        = string
  default     = "74.50.53.153"
}

variable "hostname" {
  description = "Public host served by Apache. Apache already owns ports 80 and 443 for this name."
  type        = string
  default     = "oes.com.ng"
}

variable "host_port" {
  description = "Port on the VPS where Tomcat is published for Apache to proxy."
  type        = number
  default     = 8080
}

variable "replicas" {
  description = "Number of Tomcat pods."
  type        = number
  default     = 1
}

variable "ghcr_username" {
  description = "GitHub user that can pull the image. Required only when the GHCR package is private."
  type        = string
  default     = ""
}

variable "ghcr_token" {
  description = "Personal access token with read:packages. Required only when the GHCR package is private."
  type        = string
  sensitive   = true
  default     = ""
}
