# Terraform Docker Infrastructure Lab

Декларативное развертывание изолированной сетевой инфраструктуры и контейнеров (`tf-web-server`, `tf-db-server`) на языке HCL для последующей конфигурации через Ansible.

## Команды запуска
* `terraform init` — инициализация провайдера Docker
* `terraform plan` — проверка плана изменений
* `terraform apply` — создание сети и контейнеров
* `terraform destroy` — удаление созданной инфраструктуры
