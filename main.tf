terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5.1"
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

resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tftpl", {
    web_ssh_port = var.web_ssh_port
    db_ssh_port  = var.db_ssh_port
  })
  filename        = pathexpand("~/ansible-lab/inventory.ini")
  file_permission = "0644"
}

resource "terraform_data" "run_ansible" {
  depends_on = [
    docker_container.web,
    docker_container.db,
    local_file.ansible_inventory
  ]

  triggers_replace = [
    docker_container.web.id,
    docker_container.db.id
  ]

  provisioner "local-exec" {
    working_dir = pathexpand("~/ansible-lab")
    command     = "sleep 3 && ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory.ini site.yml --vault-password-file ~/.vault_pass.txt"
  }
}
