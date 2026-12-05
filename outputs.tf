output "container_ips" {
  description = "Внутренние IP-адреса всех развернутых контейнеров"
  value       = { for k, v in module.servers : k => v.ip_address }
}

output "web_url" {
  description = "Адрес веб-сервера в браузере"
  value       = "http://localhost:${var.containers["web"].web_port}"
}
