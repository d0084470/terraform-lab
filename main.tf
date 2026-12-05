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

module "servers" {
  source   = "./modules/docker_server"
  for_each = var.containers

  container_name = each.value.name
  image_id       = data.docker_image.ubuntu_ansible.id
  network_name   = docker_network.lab_net.name
  ssh_port       = each.value.ssh_port
  web_port       = each.value.web_port
}

resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tftpl", {
    web_ssh_port = var.containers["web"].ssh_port
    db_ssh_port  = var.containers["db"].ssh_port
  })
  filename        = pathexpand("~/ansible-lab/inventory.ini")
  file_permission = "0644"
}

resource "terraform_data" "run_ansible" {
  depends_on = [
    module.servers,
    local_file.ansible_inventory
  ]

  triggers_replace = [
    for server in module.servers : server.container_id
  ]

  provisioner "local-exec" {
    working_dir = pathexpand("~/ansible-lab")
    command     = "sleep 3 && ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i inventory.ini site.yml --vault-password-file ~/.vault_pass.txt"
  }
}
