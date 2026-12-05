terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

resource "docker_container" "this" {
  name         = var.container_name
  image        = var.image_id
  network_mode = "bridge"

  ports {
    internal = 22
    external = var.ssh_port
  }

  dynamic "ports" {
    for_each = var.web_port != null ? [var.web_port] : []
    content {
      internal = 80
      external = ports.value
    }
  }

  networks_advanced {
    name = var.network_name
  }
}
