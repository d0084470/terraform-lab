output "container_id" {
  description = "ID созданного контейнера"
  value       = docker_container.this.id
}

output "ip_address" {
  description = "Внутренний IP-адрес контейнера"
  value       = docker_container.this.network_data[0].ip_address
}
