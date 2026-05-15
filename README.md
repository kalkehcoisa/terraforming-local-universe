# terraforming-local-universe

Repositório de estudos de arquitetura AWS com Terraform e LocalStack.

## Estrutura

```
projects/
  01-s3-lambda-dynamodb/   Upload de arquivos → Lambda → DynamoDB
```

## Pré-requisitos

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.6
- [LocalStack](https://docs.localstack.cloud/getting-started/installation/) >= 3.x
- [AWS CLI](https://aws.amazon.com/cli/) (configurado com dummy credentials para LocalStack)
- Python 3.11+
- Docker (para rodar o LocalStack)

## Configuração rápida

```bash
# 1. Subir o LocalStack
docker run --rm -d -p 4566:4566 --name localstack localstack/localstack

# 2. Configurar credenciais dummy no AWS CLI
aws configure set aws_access_key_id test
aws configure set aws_secret_access_key test
aws configure set region us-east-1

# 3. Entrar no projeto desejado e seguir o README local
cd projects/01-s3-lambda-dynamodb
```
