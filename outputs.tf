output "web_container_ip" {
  description = "Внутренний IP-адрес веб-сервера"
  value       = docker_container.web.network_data[0].ip_address
}

output "db_container_ip" {
  description = "Внутренний IP-адрес сервера баз данных"
  value       = docker_container.db.network_data[0].ip_address
}

output "web_url" {
  description = "Адрес веб-сервера в браузере"
  value       = "http://localhost:${var.web_external_port}"
}
