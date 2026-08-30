# frozen_string_literal: true

require_relative '../ports/task_repository'

module Adapters
  # Implementação em memória da porta TaskRepository, útil
  # para testes e para servir de exemplo de como implementar um adapter real.
  class InMemoryTaskRepository < Ports::TaskRepository
    def initialize
      super
      @items = {}
    end

    def find(id)
      @items[id]
    end

    def save(task)
      @items[task.id] = task
    end

    def all
      @items.values
    end
  end
end
