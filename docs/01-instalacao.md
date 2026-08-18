# Instalação por sistema operacional

## Dependências

Obrigatórias:

- Git;
- Docker Engine com Docker Compose v2;
- AWS CLI v2.

Opcional:

- VS Code;
- LocalStack CLI ou `awslocal`.

Depois de instalar, abra um novo terminal e confirme:

```text
git --version
docker --version
docker compose version
aws --version
```

## macOS — Terminal

### Opção recomendada: Homebrew

Instale o Homebrew em <https://brew.sh/>. Depois:

```bash
brew install --cask docker
brew install awscli git
open -a Docker
```

Na primeira execução, conclua a configuração do Docker Desktop e espere o ícone indicar que o engine está ativo.

Em Macs Apple Silicon, escolha sempre instaladores `arm64`/Apple silicon quando houver opção. Em Macs Intel, use `x86_64`/Intel.

Documentação: [Docker Desktop no Mac](https://docs.docker.com/desktop/setup/install/mac-install/).

## Windows 10/11 — PowerShell

### 1. Instale ou atualize o WSL 2

Abra o PowerShell como Administrador:

```powershell
wsl --install
wsl --update
```

Reinicie o computador se solicitado.

### 2. Instale as ferramentas com WinGet

```powershell
winget install --exact --id Docker.DockerDesktop
winget install --exact --id Amazon.AWSCLI
winget install --exact --id Git.Git
```

Abra o Docker Desktop e confirme em **Settings > General** que o engine baseado em WSL 2 está habilitado. Se trabalhar dentro de uma distribuição Linux, habilite-a em **Settings > Resources > WSL Integration**.

Documentação: [Docker Desktop no Windows](https://docs.docker.com/desktop/setup/install/windows-install/) e [backend WSL 2](https://docs.docker.com/desktop/features/wsl/).

## Linux — Terminal

O Docker recomenda usar o repositório oficial correspondente à distribuição. Não use scripts aleatórios da internet em máquinas de produção.

### Ubuntu/Debian: Docker pelo repositório oficial

```bash
sudo apt-get update
sudo apt-get install -y ca-certificates curl git unzip
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo ${UBUNTU_CODENAME:-$VERSION_CODENAME}) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"
```

Saia da sessão e entre novamente para aplicar o grupo `docker`. Em Debian puro, troque a URL e a identificação da distribuição conforme o guia oficial.

Documentação: [Docker Engine no Linux](https://docs.docker.com/engine/install/).

### AWS CLI v2 no Linux x86_64

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "/tmp/awscliv2.zip"
unzip /tmp/awscliv2.zip -d /tmp
sudo /tmp/aws/install
```

Para Linux ARM64, substitua o arquivo por `awscli-exe-linux-aarch64.zip`. Consulte a [instalação oficial da AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html).

## Preparar o repositório

```bash
git clone URL_DO_REPOSITORIO
cd NOME_DO_REPOSITORIO
```

Copiar o arquivo de ambiente:

macOS/Linux:

```bash
cp .env.example .env
```

Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

Não execute `aws configure` com credenciais reais para este laboratório. Os comandos do exercício definem valores locais explicitamente.

## Opcional: `awslocal`

`awslocal` é um wrapper que evita repetir `--endpoint-url`. A própria documentação alerta que a forma de instalação pode também instalar AWS CLI v1; para a aula, recomendamos manter AWS CLI v2 e usar o endpoint explícito.

