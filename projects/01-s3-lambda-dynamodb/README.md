# 01 · S3 + Lambda + DynamoDB

Upload de arquivo no S3 aciona um Lambda que registra metadados no DynamoDB.

## Fluxo

```
[arquivo] → S3 bucket → S3 Event → Lambda → DynamoDB (tabela de registros)
```

## Estrutura

```
terraform/
  modules/
    s3/          Bucket + notificação de evento
    lambda/      Função + IAM role + permissão S3
    dynamodb/    Tabela de registros
  envs/
    localstack/  Composição dos módulos (entry point do Terraform)
src/
  lambda/
    handler.py   Código da função Lambda
tests/
  test_handler.py
scripts/
  build_lambda.sh   Empacota o Lambda em .zip
  upload_test.sh    Faz upload de arquivo de teste no S3
```

## Uso com LocalStack

```bash
# 1. Empacotar o Lambda
bash scripts/build_lambda.sh

# 2. Provisionar infra
cd terraform/envs/localstack
terraform init
terraform apply -auto-approve

# 3. Testar
bash ../../scripts/upload_test.sh
```
