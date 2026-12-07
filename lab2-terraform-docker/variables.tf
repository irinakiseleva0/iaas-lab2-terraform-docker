variable "project" {
  description = "Project name: prefix of every object and value of the 'project' label."
  type        = string
  default     = "notes"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,19}$", var.project))
    error_message = "project must be 2-20 characters: lowercase letters, digits and '-', starting with a letter."
  }
}

variable "docker_host" {
  description = "Docker daemon to manage (local socket, or ssh://user@host)."
  type        = string
  default     = "unix:///var/run/docker.sock"

  validation {
    condition     = can(regex("^(unix|ssh|tcp)://", var.docker_host))
    error_message = "docker_host must start with unix://, ssh:// or tcp://."
  }
}

variable "host_ip" {
  description = "Host-only IP of the docker host VM (used in the outputs)."
  type        = string
  default     = "192.168.56.20"

  validation {
    condition     = can(cidrhost("${var.host_ip}/32", 0))
    error_message = "host_ip must be a valid IPv4 address."
  }
}

variable "proxy_port" {
  description = "Port published on the docker host for the Nginx proxy."
  type        = number
  default     = 8080

  validation {
    condition     = var.proxy_port > 1024 && var.proxy_port < 65536
    error_message = "proxy_port must be between 1025 and 65535 (no privileged ports)."
  }
}

variable "frontend_subnet" {
  description = "CIDR of the frontend (public-like) Docker network."
  type        = string
  default     = "172.30.1.0/24"

  validation {
    condition     = can(cidrhost(var.frontend_subnet, 0)) && startswith(var.frontend_subnet, "172.")
    error_message = "frontend_subnet must be a valid CIDR in 172.16.0.0/12."
  }
}

variable "backend_subnet" {
  description = "CIDR of the backend (internal, no Internet) Docker network."
  type        = string
  default     = "172.30.2.0/24"

  validation {
    condition     = can(cidrhost(var.backend_subnet, 0)) && startswith(var.backend_subnet, "172.")
    error_message = "backend_subnet must be a valid CIDR in 172.16.0.0/12."
  }
}

variable "postgres_image" {
  description = "PostgreSQL image, pinned tag."
  type        = string
  default     = "postgres:16-alpine"

  validation {
    condition     = !endswith(var.postgres_image, ":latest") && length(split(":", var.postgres_image)) == 2
    error_message = "Use a pinned tag (not latest), e.g. postgres:16-alpine."
  }
}

variable "nginx_image" {
  description = "Nginx image, pinned tag."
  type        = string
  default     = "nginx:1.27-alpine"

  validation {
    condition     = !endswith(var.nginx_image, ":latest") && length(split(":", var.nginx_image)) == 2
    error_message = "Use a pinned tag (not latest), e.g. nginx:1.27-alpine."
  }
}

variable "db_name" {
  description = "PostgreSQL database name."
  type        = string
  default     = "notes"
}

variable "db_user" {
  description = "PostgreSQL user of the application."
  type        = string
  default     = "notes"
}
