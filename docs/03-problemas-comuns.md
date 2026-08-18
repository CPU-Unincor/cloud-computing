# Problemas comuns

## `docker: command not found`

Docker não está instalado ou o terminal ainda não recebeu o novo `PATH`. Instale-o, reinicie o terminal e teste `docker --version`.

## `Cannot connect to the Docker daemon`

O Docker Engine não está ativo. Abra o Docker Desktop no macOS/Windows ou, no Linux:

```bash
sudo systemctl start docker
```

## `permission denied` no socket do Docker (Linux)

Confirme que seu usuário está no grupo:

```bash
groups
```

Depois de `sudo usermod -aG docker "$USER"`, é necessário sair da sessão e entrar novamente. Evite transformar `sudo docker` em solução permanente.

## LocalStack não fica `healthy`

```bash
docker compose ps
docker compose logs localstack
docker info
```

Verifique se a porta 4566 já está em uso e se o Docker tem memória e espaço em disco suficientes.

## `Unable to locate credentials`

Defina as variáveis `AWS_ACCESS_KEY_ID` e `AWS_SECRET_ACCESS_KEY` como `test`, conforme o laboratório. Elas são locais e fictícias.

## A AWS CLI tenta acessar a internet

Confirme que o comando contém exatamente:

```text
--endpoint-url=http://localhost:4566
```

Sem esse parâmetro, a CLI pode tentar chamar endpoints reais da AWS. Interrompa o comando e não informe credenciais reais.

## PowerShell altera o comportamento do `curl`

Use `Invoke-RestMethod` no PowerShell. O comando `curl` pode ser alias ou ter comportamento diferente conforme a versão.

## Porta 4566 ocupada

macOS/Linux:

```bash
lsof -i :4566
```

Windows PowerShell:

```powershell
Get-NetTCPConnection -LocalPort 4566 -ErrorAction SilentlyContinue
```

Encerre o processo conflitante ou altere a porta do lado esquerdo em `compose.yaml` e ajuste o endpoint usado nos comandos.

## Reiniciar do zero

Este comando apaga os recursos persistidos no volume local:

```bash
docker compose down -v
docker compose up -d
```

