terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Frontend: public-like network (the proxy publishes a port from here)
resource "docker_network" "frontend" {
  name   = "${var.project}-frontend"
  driver = "bridge"

  ipam_config {
    subnet  = var.frontend_subnet
    gateway = cidrhost(var.frontend_subnet, 1)
  }

  dynamic "labels" {
    for_each = var.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}

# Backend: internal network, no route to the Internet (like a private subnet)
resource "docker_network" "backend" {
  name     = "${var.project}-backend"
  driver   = "bridge"
  internal = true

  ipam_config {
    subnet  = var.backend_subnet
    gateway = cidrhost(var.backend_subnet, 1)
  }

  dynamic "labels" {
    for_each = var.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}
