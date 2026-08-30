# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/).

## [Unreleased]

### Added

- Estrutura inicial gerada por `agentic_dev_workflow init --example-domain task`:
  Arquitetura Hexagonal (`lib/domain`, `lib/ports`, `lib/adapters`), RSpec,
  RuboCop (perfil `pragmatic`), Docker, CI (GitHub Actions) e observabilidade
  (Prometheus/Grafana).
- Specs para `Domain::Task` e `Adapters::InMemoryTaskRepository`.
