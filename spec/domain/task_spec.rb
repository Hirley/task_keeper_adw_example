# frozen_string_literal: true

require_relative '../../lib/domain/task'

RSpec.describe Domain::Task do
  subject(:task) { described_class.new(id: 1, title: 'Escrever o artigo do LinkedIn') }

  it 'começa como não concluída por padrão' do
    expect(task.done).to be false
  end

  it 'expõe id e title informados no construtor' do
    expect(task.id).to eq(1)
    expect(task.title).to eq('Escrever o artigo do LinkedIn')
  end

  describe '#complete' do
    it 'retorna uma nova Task marcada como concluída' do
      completed = task.complete

      expect(completed.done).to be true
    end

    it 'não muda o estado da Task original (imutabilidade)' do
      task.complete

      expect(task.done).to be false
    end

    it 'preserva id e title na Task concluída' do
      completed = task.complete

      expect(completed.id).to eq(task.id)
      expect(completed.title).to eq(task.title)
    end
  end
end
