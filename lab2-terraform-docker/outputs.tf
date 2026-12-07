output "url" {
  description = "Application URL from the laptop (through the proxy)."
  value       = "http://${var.host_ip}:${var.proxy_port}/"
}

output "healthz" {
  description = "Health check URL from the docker host."
  value       = "http://localhost:${var.proxy_port}/healthz"
}

output "networks" {
  description = "Docker networks created by the module."
  value = {
    frontend = module.networks.frontend_name
    backend  = module.networks.backend_name
  }
}

output "volume" {
  description = "Persistent volume of PostgreSQL."
  value       = docker_volume.pgdata.name
}

output "containers" {
  description = "Names of the containers."
  value       = [docker_container.proxy.name, docker_container.app.name, docker_container.db.name]
}

output "db_password" {
  description = "Generated DB password (hidden in the CLI, but still in the state!)."
  value       = random_password.db.result
  sensitive   = true
}
