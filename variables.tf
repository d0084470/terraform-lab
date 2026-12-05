variable "network_name" {
  description = "Имя виртуальной сети Docker"
  type        = string
  default     = "terraform-lab-net"
}

variable "image_name" {
  description = "Базовый Docker-образ для контейнеров"
  type        = string
  default     = "ubuntu24-ansible:latest"
}

variable "containers" {
  description = "Конфигурация серверов для развертывания"
  type = map(object({
    name     = string
    ssh_port = number
    web_port = optional(number)
  }))
  default = {
    web = {
      name     = "tf-web-server"
      ssh_port = 2222
      web_port = 8080
    }
    db = {
      name     = "tf-db-server"
      ssh_port = 2223
    }
  }
}
