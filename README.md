# devops-p12-terraform

Практическая работа П12: модульная конфигурация Terraform для Yandex Cloud.

## Структура

- `modules/network` — создание VPC-сети и двух подсетей (`ru-central1-a` и `ru-central1-d`).
- `modules/compute` — создание загрузочного диска из образа `ubuntu-2404-lts` и виртуальной машины (`standard-v3`, 2 vCPU, 2 GB RAM, `core_fraction = 20`). Для `front` включается `nat = true` и установка nginx через cloud-init, для `back` — только внутренний IP.
- `env/dev` — окружение разработки (`10.10.1.0/24` и `10.10.2.0/24`).
- `env/prod` — боевое окружение (`10.20.1.0/24` и `10.20.2.0/24`).
- `report/Отчет_П12.docx` — отчет по работе.

## Запуск

Перед запуском задать переменные окружения для сервисного аккаунта Yandex Cloud:

```bash
export YC_SERVICE_ACCOUNT_KEY_FILE=~/yc-sa-key.json
export YC_CLOUD_ID=<cloud-id>
export YC_FOLDER_ID=<folder-id>
```

Развёртывание и удаление окружения `dev`:

```bash
cd env/dev
terraform init
terraform plan
terraform apply
terraform destroy
```

Файлы состояния (`*.tfstate`), кэш провайдеров (`.terraform/`) и ключи сервисного аккаунта исключены через `.gitignore`.
