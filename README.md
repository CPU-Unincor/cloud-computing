# Computação em Nuvem — Laboratório LocalStack

Repositório-base para executar serviços compatíveis com AWS localmente, usando Docker e LocalStack.

## Objetivos

- compreender a diferença entre nuvem real e emulação local;
- executar infraestrutura local reproduzível;
- usar AWS CLI com um endpoint alternativo;
- criar, consultar e remover recursos S3;
- preparar a base para Lambda, DynamoDB, SQS, SNS e IaC.

## Início rápido

1. Instale as dependências conforme seu sistema em [`docs/01-instalacao.md`](docs/01-instalacao.md).
2. Verifique Docker e AWS CLI:

   macOS/Linux:

   ```bash
   bash scripts/check.sh
   ```

   Windows PowerShell:

   ```powershell
   .\scripts\check.ps1
   ```

3. Inicie o ambiente:

   ```bash
   docker compose up -d
   docker compose ps
   ```

4. Aguarde o estado `healthy` e faça o laboratório em [`docs/02-laboratorio-s3.md`](docs/02-laboratorio-s3.md).

## Comandos essenciais

```bash
docker compose up -d
docker compose logs -f localstack
docker compose ps
docker compose down
docker compose down -v
```

> `docker compose down -v` também apaga o volume e os recursos locais persistidos. Use somente quando quiser reiniciar o laboratório do zero.

## Estrutura

```text
.
├── compose.yaml
├── .env.example
├── docs/
│   ├── 00-conceitos.md
│   ├── 01-instalacao.md
│   ├── 02-laboratorio-s3.md
│   └── 03-problemas-comuns.md
└── scripts/
    ├── check.sh
    └── check.ps1
```

## Segurança

As credenciais `test/test` deste repositório são fictícias e servem apenas para o LocalStack. Nunca publique credenciais reais da AWS no Git.

## Referências oficiais

- [Instalação do LocalStack](https://docs.localstack.cloud/aws/getting-started/installation/)
- [AWS CLI com LocalStack](https://docs.localstack.cloud/aws/connecting/aws-cli/)
- [Docker Desktop](https://docs.docker.com/desktop/)
- [Instalação da AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

