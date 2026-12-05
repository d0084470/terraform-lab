variable "container_name" {
  description = "Имя Docker-контейнера"
  type        = string
}

variable "image_id" {
  description = "ID базового Docker-образа"
  type        = string
}

variable "network_name" {
  description = "Имя сети Docker"
  type        = string
}

variable "ssh_port" {
  description = "Внешний порт для SSH"
  type        = number
}

variable "web_port" {
  description = "Внешний HTTP-порт (опционально)"
  type        = number
  default     = null
}
