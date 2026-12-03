terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_network" "lab_net" {
  name = var.network_name
}

data "docker_image" "ubuntu_ansible" {
  name = var.image_name
}

resource "docker_container" "web" {
  name         = "tf-web-server"
  image        = data.docker_image.ubuntu_ansible.id
  network_mode = "bridge"

  ports {
    internal = 22
    external = var.web_ssh_port
  }

  ports {
    internal = 80
    external = var.web_external_port
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}

resource "docker_container" "db" {
  name         = "tf-db-server"
  image        = data.docker_image.ubuntu_ansible.id
  network_mode = "bridge"

  ports {
    internal = 22
    external = var.db_ssh_port
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}
