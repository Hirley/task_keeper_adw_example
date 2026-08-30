# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/).

## [Unreleased]

### Added

- Estrutura inicial gerada por `agentic_dev_workflow init --example-domain task`:
  Arquitetura Hexagonal (`lib/domain`, `lib/ports`, `lib/adapters`), RSpec,
  RuboCop (perfil `pragmatic`), Docker, CI (GitHub Actions) e observabilidade
  (Prometheus/Grafana).
- Specs para `Domain::Task` e `Adapters::InMemoryTaskRepository`.
- API HTTP mínima (`lib/adapters/http/tasks_app.rb`, Rack puro) expondo
  `Task` via JSON: `GET /tasks`, `POST /tasks`, `GET /tasks/:id`,
  `PATCH /tasks/:id/complete`. Servida via `config.ru` e pelo serviço
  `web` do `docker-compose.yml` (porta `9292`).
- `.gitattributes` fixando `eol=lf` para evitar divergência de
  line-endings entre Windows e o container Linux (CI/Docker).

### Fixed

- Removido o campo `version` obsoleto de `docker-compose.yml` e
  `docker-compose.observability.yml`.
