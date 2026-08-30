# frozen_string_literal: true

require 'json'
require 'rack/test'
require_relative '../../../lib/domain/task'
require_relative '../../../lib/adapters/in_memory_task_repository'
require_relative '../../../lib/adapters/http/tasks_app'

RSpec.describe Adapters::Http::TasksApp do
  include Rack::Test::Methods

  let(:repository) { Adapters::InMemoryTaskRepository.new }
  let(:app) { described_class.new(repository: repository) }

  describe 'GET /tasks' do
    it 'retorna lista vazia quando não há tasks' do
      get '/tasks'

      expect(last_response.status).to eq(200)
      expect(JSON.parse(last_response.body)).to eq([])
    end

    it 'retorna as tasks salvas' do
      repository.save(Domain::Task.new(id: '1', title: 'Escrever specs'))

      get '/tasks'

      expect(JSON.parse(last_response.body)).to eq(
        [{ 'id' => '1', 'title' => 'Escrever specs', 'done' => false }]
      )
    end
  end

  describe 'POST /tasks' do
    it 'cria uma task e retorna 201' do
      post '/tasks', JSON.generate({ id: '1', title: 'Nova task' }), { 'CONTENT_TYPE' => 'application/json' }

      expect(last_response.status).to eq(201)
      expect(JSON.parse(last_response.body)).to eq({ 'id' => '1', 'title' => 'Nova task', 'done' => false })
      expect(repository.find('1')).not_to be_nil
    end

    it 'retorna 422 quando falta title' do
      post '/tasks', JSON.generate({ id: '1' }), { 'CONTENT_TYPE' => 'application/json' }

      expect(last_response.status).to eq(422)
    end

    it 'retorna 400 quando o corpo não é JSON válido' do
      post '/tasks', 'não-é-json', { 'CONTENT_TYPE' => 'application/json' }

      expect(last_response.status).to eq(400)
    end
  end

  describe 'GET /tasks/:id' do
    it 'retorna a task quando existe' do
      repository.save(Domain::Task.new(id: '1', title: 'Existente'))

      get '/tasks/1'

      expect(last_response.status).to eq(200)
      expect(JSON.parse(last_response.body)).to eq({ 'id' => '1', 'title' => 'Existente', 'done' => false })
    end

    it 'retorna 404 quando não existe' do
      get '/tasks/inexistente'

      expect(last_response.status).to eq(404)
    end
  end

  describe 'PATCH /tasks/:id/complete' do
    it 'marca a task como concluída' do
      repository.save(Domain::Task.new(id: '1', title: 'Pendente'))

      patch '/tasks/1/complete'

      expect(last_response.status).to eq(200)
      expect(JSON.parse(last_response.body)['done']).to be(true)
      expect(repository.find('1').done).to be(true)
    end

    it 'retorna 404 quando a task não existe' do
      patch '/tasks/inexistente/complete'

      expect(last_response.status).to eq(404)
    end
  end
end
