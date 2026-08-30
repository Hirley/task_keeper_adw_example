# frozen_string_literal: true

require_relative 'lib/domain/task'
require_relative 'lib/adapters/in_memory_task_repository'
require_relative 'lib/adapters/http/tasks_app'

repository = Adapters::InMemoryTaskRepository.new
run Adapters::Http::TasksApp.new(repository: repository)
