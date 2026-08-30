# frozen_string_literal: true

require_relative '../../lib/domain/task'
require_relative '../../lib/adapters/in_memory_task_repository'

RSpec.describe Adapters::InMemoryTaskRepository do
  subject(:repository) { described_class.new }

  let(:task) { Domain::Task.new(id: 1, title: 'Revisar PR') }

  describe '#find' do
    it 'retorna nil quando a task não existe' do
      expect(repository.find(1)).to be_nil
    end

    it 'retorna a task salva pelo id' do
      repository.save(task)

      expect(repository.find(1)).to eq(task)
    end
  end

  describe '#save' do
    it 'persiste a task para leitura posterior' do
      repository.save(task)

      expect(repository.all).to contain_exactly(task)
    end

    it 'sobrescreve a task existente com o mesmo id' do
      repository.save(task)
      completed = task.complete
      repository.save(completed)

      expect(repository.find(1)).to eq(completed)
    end
  end

  describe '#all' do
    it 'retorna vazio quando não há tasks' do
      expect(repository.all).to eq([])
    end

    it 'retorna todas as tasks salvas' do
      other = Domain::Task.new(id: 2, title: 'Escrever specs')
      repository.save(task)
      repository.save(other)

      expect(repository.all).to contain_exactly(task, other)
    end
  end
end
