# InfraRelay

InfraRelay é um projeto demonstrativo de DevOps que apresenta o ciclo completo de entrega de uma API: desenvolvimento, testes, build, publicação de imagem, implantação, monitoramento e GitOps.

A aplicação de exemplo é uma API REST em NestJS com PostgreSQL. O foco principal está na infraestrutura, automação, segurança e observabilidade.

## Tecnologias

- Node.js, TypeScript e NestJS
- PostgreSQL e TypeORM
- Docker e Docker Compose
- Nginx
- Kubernetes e Kind
- Helm
- GitHub Actions
- Terraform e AWS
- Argo CD
- Prometheus, Grafana, Loki e Promtail
- Trivy, Gitleaks, CodeQL e Dependabot
- Shell Script e Makefile

## Arquitetura

```mermaid
flowchart LR
  Client[Cliente] --> Nginx
  Nginx --> API[API NestJS]
  API --> DB[(PostgreSQL)]
  Prometheus -->|métricas| API
  API -->|logs JSON| Promtail
  Promtail --> Loki
  Grafana --> Prometheus
  Grafana --> Loki
```

Fluxo de entrega:

```text
Código → Pull Request → Testes → Imagem Docker → Registry
      → GitOps → Argo CD → Kubernetes
```

## Estrutura do projeto

```text
.
├── .github/                 # Workflows, Dependabot e templates
├── app/                     # API NestJS e testes
├── docs/                    # Arquitetura, ADRs e troubleshooting
├── gitops/                  # Aplicações e ambientes do Argo CD
├── helm/infrarelay/         # Helm Chart
├── kubernetes/              # Manifestos Kubernetes de referência
├── nginx/                   # Reverse proxy
├── observability/           # Prometheus, Grafana, Loki e Promtail
├── scripts/                 # Scripts de automação
├── terraform/               # Infraestrutura AWS opcional
├── compose.yaml
├── compose.dev.yaml
├── compose.observability.yaml
├── Dockerfile
└── Makefile
```

## Requisitos

Para executar o ambiente local:

- Docker Engine ou Docker Desktop
- Docker Compose v2
- Git
- Bash, WSL ou Git Bash

Para os demais cenários:

- Node.js 22.12 ou superior
- Make
- kubectl
- Kind
- Helm 3
- Terraform 1.7 ou superior
- Trivy

## Início rápido

Crie o arquivo de ambiente:

```bash
cp .env.example .env
```

Altere as senhas locais presentes no `.env` e inicie todos os serviços:

```bash
make compose-up
```

Também é possível executar diretamente:

```bash
docker compose -f compose.yaml -f compose.observability.yaml up -d --build
```

Para encerrar:

```bash
make compose-down
```

Os volumes persistentes não são removidos por esse comando.

## Acessos locais

| Serviço | Endereço |
|---|---|
| API | http://localhost:8080 |
| Swagger | http://localhost:8080/docs |
| Métricas | http://localhost:8080/metrics |
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3001 |
| Health do Nginx | http://localhost:8080/nginx-health |

As credenciais do Grafana são definidas no arquivo `.env`.

## API

| Método | Endpoint | Descrição |
|---|---|---|
| `GET` | `/` | Informações da aplicação |
| `GET` | `/health` | Verificação de liveness |
| `GET` | `/ready` | Verificação da conexão com PostgreSQL |
| `GET` | `/metrics` | Métricas no formato Prometheus |
| `GET` | `/tasks` | Lista as tarefas |
| `POST` | `/tasks` | Cria uma tarefa |
| `PATCH` | `/tasks/:id/complete` | Conclui uma tarefa |

Exemplo:

```bash
curl -X POST http://localhost:8080/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Validar o pipeline"}'
```

## Desenvolvimento e testes

Instale as dependências:

```bash
cd app
npm ci
```

Comandos disponíveis:

```bash
npm run start:dev
npm run lint
npm run format:check
npm run test:unit
npm run test:integration
npm run test:cov
npm run build
```

Pela raiz do projeto:

```bash
make lint
make test
make build
```

## Docker

O Dockerfile utiliza build multi-stage e uma imagem final baseada em Alpine. O processo executa como usuário não-root, utiliza `tini`, possui health check e não armazena segredos na imagem.

O ambiente Docker Compose contém:

- API
- PostgreSQL com volume persistente
- Nginx como reverse proxy
- Prometheus
- Grafana com dashboard provisionado
- Loki e Promtail

## Kubernetes e Helm

Crie o cluster local e faça o deploy:

```bash
make k8s-create
make k8s-deploy
make k8s-status
```

Se o Ingress não estiver disponível, acesse a API com port-forward:

```bash
kubectl port-forward -n infrarelay svc/infrarelay 8080:80
```

Valide o Helm Chart:

```bash
make helm-lint
```

O Chart permite configurar imagem, tag, réplicas, recursos, Ingress, variáveis de ambiente, autoscaling, probes e PostgreSQL.

Para consultar e reverter releases:

```bash
helm history infrarelay -n infrarelay
helm rollback infrarelay REVISION -n infrarelay
```

## GitHub Actions

Pull requests executam:

- lint e formatação
- testes e cobertura
- build da aplicação e da imagem
- validação do Compose, Helm e Terraform
- análise de dependências, segredos e vulnerabilidades

Na branch principal, o pipeline publica a imagem no GitHub Container Registry e atualiza a tag do ambiente GitOps de desenvolvimento. Tags no formato `vX.Y.Z` geram releases no GitHub.

As imagens do projeto são publicadas em `ghcr.io/phx90/infrarelay`.

## GitOps com Argo CD

Os manifestos estão em `gitops/`:

- desenvolvimento possui sincronização automática, prune e self-healing;
- produção exige sincronização manual;
- as versões das imagens são declaradas por ambiente;
- secrets devem ser fornecidos externamente.

Consulte [gitops/README.md](gitops/README.md) para instalação e rollback.

## Terraform

O Terraform modela uma infraestrutura AWS com:

- VPC e sub-redes públicas e privadas
- Internet Gateway e rotas
- cluster EKS e node group
- registro ECR
- banco PostgreSQL no RDS
- Security Groups, variáveis e outputs

Validação local:

```bash
make terraform-fmt
make terraform-validate
```

A configuração padrão não cria recursos. A criação na AWS exige habilitação e confirmação explícitas:

```hcl
enable_cloud_resources = true
confirmation            = "CREATE-INFRARELAY"
```

Executar `terraform apply` nessa condição pode gerar custos com EKS, EC2, RDS, armazenamento, endereços IPv4 e tráfego. Leia [terraform/README.md](terraform/README.md) antes de habilitar recursos.

## Observabilidade

Prometheus coleta métricas HTTP e do processo Node.js. O Grafana recebe automaticamente os datasources e o dashboard do projeto. Os logs JSON são enviados pelo Promtail ao Loki e podem ser consultados no Grafana.

As regras de alerta cobrem:

- API indisponível
- alta taxa de erros
- latência elevada
- uso elevado de CPU
- uso elevado de memória

## Segurança

O projeto aplica:

- containers não-root e filesystem read-only
- capabilities removidas e `no-new-privileges`
- SecurityContext, seccomp e NetworkPolicies
- limites de recursos e probes Kubernetes
- validação de entrada
- headers de segurança e rate limiting no Nginx
- secrets fora do código e das imagens
- logs sem credenciais
- Actions com permissões mínimas e versões fixadas
- CodeQL, Dependabot, Gitleaks, dependency review e Trivy

Consulte [SECURITY.md](SECURITY.md) para reporte de vulnerabilidades e gerenciamento de secrets.

## Comandos principais

| Comando | Descrição |
|---|---|
| `make setup` | Verifica o Docker e cria o `.env` |
| `make compose-up` | Inicia a aplicação e a observabilidade |
| `make compose-down` | Encerra os containers |
| `make logs` | Exibe os logs dos serviços |
| `make lint` | Executa lint e verificação de formato |
| `make test` | Executa testes com cobertura |
| `make build` | Compila a aplicação |
| `make k8s-create` | Cria o cluster Kind |
| `make k8s-deploy` | Faz o deploy com Helm |
| `make k8s-status` | Exibe os recursos Kubernetes |
| `make k8s-destroy` | Exclui o cluster local |
| `make helm-lint` | Valida o Helm Chart |
| `make terraform-validate` | Valida o Terraform |
| `make security-scan` | Executa o Trivy |
| `make validate` | Executa as validações disponíveis |

## Limitações

- PostgreSQL, Prometheus, Grafana e Loki são executados em instância única no ambiente local.
- O PostgreSQL incluído no Helm Chart é demonstrativo; produção deve utilizar banco gerenciado.
- O HPA depende do Metrics Server.
- Os alertas não possuem um canal de notificação configurado.
- Produção requer TLS, migrations, gestão externa de secrets e estratégia de backup.
- A infraestrutura AWS não foi aplicada para evitar custos.

## Documentação adicional

- [Visão de arquitetura](docs/architecture/overview.md)
- [Decisões arquiteturais](docs/adr/)
- [Guia de demonstração](docs/demo.md)
- [Troubleshooting](docs/troubleshooting/README.md)
- [Como contribuir](CONTRIBUTING.md)
- [Política de segurança](SECURITY.md)

## Licença

Distribuído sob a [Licença MIT](LICENSE).
