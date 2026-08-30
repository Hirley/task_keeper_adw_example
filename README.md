# task_keeper_adw_example

Projeto de exemplo gerado com a gem
[`agentic_dev_workflow`](https://github.com/Hirley/agentic_dev_workflow) (`adw`),
inspirado no domínio do
[task_keeper_api](https://github.com/Hirley/task_keeper_api) — uma aplicação
Rails full-stack para times organizarem suas demandas.

Este repositório **não** replica a stack Rails do `task_keeper_api`. O
objetivo é servir de vitrine: mostrar, com um domínio real e reconhecível
(`Task`), o que a gem `adw` gera automaticamente quando rodada em um
projeto Ruby — Arquitetura Hexagonal, TDD-first, Docker, CI e
observabilidade — prontos para colaboração entre humanos e IAs.

## Como este projeto foi criado

```bash
# gem ainda não publicada no RubyGems — instalada a partir do source local
gem build agentic_dev_workflow.gemspec
gem install ./agentic_dev_workflow-0.1.0.gem

mkdir task_keeper_adw_example && cd task_keeper_adw_example
git init

agentic_dev_workflow init . --example-domain task --profile pragmatic
```

Um único comando gerou:

| Arquivo/pasta | Papel |
|---|---|
| `lib/domain/task.rb` | Entidade de domínio (`Task`), sem dependências externas |
| `lib/ports/task_repository.rb` | Porta (interface) de persistência |
| `lib/adapters/in_memory_task_repository.rb` | Adapter em memória, implementando a porta |
| `spec/` | `.rspec` + `spec_helper.rb` prontos para RSpec |
| `.rubocop.yml` | Lint no perfil `pragmatic` |
| `Dockerfile`, `docker-compose.yml` | Ambiente local containerizado |
| `docker-compose.observability.yml`, `observability/prometheus.yml` | Stack de observabilidade (Prometheus/Grafana) |
| `.github/workflows/ci.yml` | CI: RSpec + RuboCop + `bundler-audit` |
| `CLAUDE.md` | Contrato de colaboração humano-IA (Red → Green → Refactor) |
| `ROADMAP.md` | Plano de fases do projeto |

As specs em `spec/domain/task_spec.rb` e
`spec/adapters/in_memory_task_repository_spec.rb` foram escritas em seguida,
seguindo o fluxo **Red → Green → Refactor** descrito em
[CLAUDE.md](CLAUDE.md).

## Rodando localmente

```bash
bundle install
bundle exec rspec              # suíte de testes
bundle exec rubocop            # lint
```

## API HTTP mínima

Além do scaffold gerado pela `adw`, este repositório inclui uma API REST
mínima (`lib/adapters/http/tasks_app.rb`) escrita em Rack puro — um adapter
HTTP que só traduz requisições para chamadas no domínio/porta já existentes,
sem framework web. Serve como exemplo de um segundo adapter "driving" além
das specs.

Subindo via Docker Compose:

```bash
docker compose up web
```

A API fica disponível em `http://localhost:9292`:

| Método | Rota | Descrição |
|---|---|---|
| `GET` | `/tasks` | Lista todas as tasks |
| `POST` | `/tasks` | Cria uma task (`{"id": "...", "title": "..."}`) |
| `GET` | `/tasks/:id` | Mostra uma task (404 se não existir) |
| `PATCH` | `/tasks/:id/complete` | Marca a task como concluída |

Exemplo:

```bash
curl -X POST http://localhost:9292/tasks \
  -H "Content-Type: application/json" \
  -d '{"id":"1","title":"Escrever artigo"}'

curl -X PATCH http://localhost:9292/tasks/1/complete
```

A persistência é em memória (`Adapters::InMemoryTaskRepository`) — os dados
somem quando o container é reiniciado, propositalmente, já que é só um
exemplo.

## Créditos

- Domínio inspirado em [task_keeper_api](https://github.com/Hirley/task_keeper_api)
  (Hirley Esmeraldo Ribeiro).
- Scaffold gerado por [agentic_dev_workflow](https://github.com/Hirley/agentic_dev_workflow).
