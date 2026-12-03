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

variable "web_external_port" {
  description = "Внешний HTTP-порт для веб-сервера"
  type        = number
  default     = 8080
}

variable "web_ssh_port" {
  description = "Внешний SSH-порт для веб-сервера"
  type        = number
  default     = 2222
}

variable "db_ssh_port" {
  description = "Внешний SSH-порт для сервера БД"
  type        = number
  default     = 2223
}
