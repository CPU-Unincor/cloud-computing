# Conceitos antes da prática

## O que é o LocalStack?

LocalStack executa, na máquina do desenvolvedor, APIs compatíveis com diversos serviços da AWS. Ele é útil para aprendizado, desenvolvimento e testes automatizados sem criar recursos reais a cada tentativa.

O LocalStack não é a AWS e não reproduz necessariamente todos os detalhes de produção. O laboratório local reduz custo e tempo de feedback, mas a aplicação ainda precisa ser validada em um ambiente real antes de chegar à produção.

## Componentes do laboratório

| Componente | Papel |
| --- | --- |
| Docker Engine | Executa contêineres |
| Docker Compose | Declara e controla o ambiente |
| LocalStack | Emula APIs de serviços AWS |
| AWS CLI | Envia comandos para essas APIs |
| Porta 4566 | Gateway principal do LocalStack |
| `--endpoint-url` | Redireciona a AWS CLI para a máquina local |

## O caminho de uma requisição

1. O aluno executa um comando `aws`.
2. `--endpoint-url=http://localhost:4566` evita o envio à AWS real.
3. O gateway do LocalStack recebe a chamada.
4. O serviço emulado cria ou consulta o recurso local.
5. A AWS CLI exibe a resposta no terminal.

## Credenciais locais

A AWS CLI exige credenciais para assinar as requisições, mesmo neste laboratório. Usaremos `test/test`. Elas não dão acesso a uma conta real.

## LocalStack gratuito e recursos autenticados

O conjunto de funcionalidades e os requisitos de autenticação podem mudar entre edições do LocalStack. Este repositório começa com S3 e a imagem pública. Consulte a documentação oficial antes de acrescentar recursos que possam exigir conta, token ou edição paga.

