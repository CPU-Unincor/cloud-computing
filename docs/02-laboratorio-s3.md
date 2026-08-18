# Laboratório 1 — Armazenamento de objetos com S3

## Resultado esperado

Ao final, você terá um bucket local, um arquivo enviado, uma cópia baixada e os recursos removidos.

## 1. Iniciar o LocalStack

```bash
docker compose up -d
docker compose ps
```

O serviço deve aparecer como `healthy`. Para acompanhar:

```bash
docker compose logs -f localstack
```

Use `Ctrl+C` para sair dos logs; isso não encerra o contêiner.

## 2. Definir credenciais fictícias

macOS/Linux:

```bash
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
```

Windows PowerShell:

```powershell
$env:AWS_ACCESS_KEY_ID="test"
$env:AWS_SECRET_ACCESS_KEY="test"
$env:AWS_DEFAULT_REGION="us-east-1"
```

## 3. Verificar a saúde

macOS/Linux:

```bash
curl http://localhost:4566/_localstack/health
```

Windows PowerShell:

```powershell
Invoke-RestMethod http://localhost:4566/_localstack/health
```

## 4. Criar um bucket

Escolha um nome único para a turma, usando minúsculas e hífens:

```bash
aws --endpoint-url=http://localhost:4566 s3 mb s3://cc-nome-sobrenome
aws --endpoint-url=http://localhost:4566 s3 ls
```

## 5. Criar e enviar um objeto

macOS/Linux:

```bash
echo "Minha primeira nuvem local" > mensagem.txt
aws --endpoint-url=http://localhost:4566 s3 cp mensagem.txt s3://cc-nome-sobrenome/aula/mensagem.txt
```

Windows PowerShell:

```powershell
"Minha primeira nuvem local" | Set-Content mensagem.txt
aws --endpoint-url=http://localhost:4566 s3 cp mensagem.txt s3://cc-nome-sobrenome/aula/mensagem.txt
```

Liste o conteúdo:

```bash
aws --endpoint-url=http://localhost:4566 s3 ls s3://cc-nome-sobrenome --recursive
```

## 6. Baixar e validar

```bash
aws --endpoint-url=http://localhost:4566 s3 cp s3://cc-nome-sobrenome/aula/mensagem.txt mensagem-baixada.txt
```

macOS/Linux:

```bash
cat mensagem-baixada.txt
```

Windows PowerShell:

```powershell
Get-Content mensagem-baixada.txt
```

## 7. Investigar

```bash
aws --endpoint-url=http://localhost:4566 s3api head-object --bucket cc-nome-sobrenome --key aula/mensagem.txt
aws --endpoint-url=http://localhost:4566 s3api list-objects-v2 --bucket cc-nome-sobrenome
```

Perguntas:

1. Qual é a diferença entre bucket, chave e objeto?
2. O caminho `aula/` é uma pasta real no S3?
3. O que ocorreria se removêssemos `--endpoint-url`?
4. Por que credenciais ainda são exigidas localmente?
5. Qual parte deste laboratório deveria mudar em produção?

## 8. Limpar os recursos

```bash
aws --endpoint-url=http://localhost:4566 s3 rb s3://cc-nome-sobrenome --force
docker compose down
```

Para também apagar o volume persistente:

```bash
docker compose down -v
```

## Desafio

Crie um segundo bucket, envie três arquivos em prefixos diferentes, liste apenas um prefixo e produza um pequeno relatório Markdown com comandos, resultados e respostas às perguntas.

