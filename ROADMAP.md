# Roadmap — Trilha de Desenvolvimento

Este roadmap define o escopo do projeto em fases. Ao concluir uma tarefa,
marque o checkbox correspondente no mesmo commit que a implementa.

Veja [CLAUDE.md](CLAUDE.md) para o fluxo de trabalho (Red → Green → Refactor).

## Fase 1: Fundação

- [x] Definir estrutura inicial do projeto (gerada via `agentic_dev_workflow init --example-domain task`)
- [x] Configurar testes automatizados (RSpec)
- [x] Configurar lint/formatação (RuboCop, perfil pragmatic)
- [x] Primeira funcionalidade com testes (Red → Green → Refactor): domínio `Task` + `InMemoryTaskRepository`

## Fase 2: Funcionalidades Principais

- [x] Adapter HTTP (Rack) mínimo expondo `Task` via API REST (`GET/POST /tasks`,
      `GET /tasks/:id`, `PATCH /tasks/:id/complete`)
- [ ] Caso de uso `CreateTask` (porta de entrada) usando `TaskRepository`
- [ ] Caso de uso `CompleteTask`
- [ ] Adapter de persistência real (ex.: arquivo ou banco), além do in-memory

## Fase 3: Integração e Polimento

- [ ] (defina as tarefas desta fase)
