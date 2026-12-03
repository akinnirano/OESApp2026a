output "site_url" {
  description = "Public site. Apache serves this host on 443 with the existing certificate and proxies to Tomcat."
  value       = "https://${var.hostname}/"
}

output "tomcat_url" {
  description = "Tomcat on the VPS. Apache proxies to this port."
  value       = "http://127.0.0.1:${var.host_port}/"
}
