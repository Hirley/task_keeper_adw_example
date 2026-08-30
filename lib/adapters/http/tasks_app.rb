# frozen_string_literal: true

require 'json'
require 'rack'
require_relative '../../domain/task'

module Adapters
  module Http
    # Adapter HTTP (Rack) que expõe a porta TaskRepository via uma API JSON
    # mínima. Não conhece nada sobre persistência real — apenas traduz
    # requisições HTTP em chamadas ao domínio/porta injetados.
    class TasksApp
      ID_PATH = %r{\A/tasks/([^/]+)\z}
      COMPLETE_PATH = %r{\A/tasks/([^/]+)/complete\z}

      def initialize(repository:)
        @repository = repository
      end

      def call(env)
        request = Rack::Request.new(env)

        case request.request_method
        when 'GET' then handle_get(request)
        when 'POST' then handle_post(request)
        when 'PATCH' then handle_patch(request)
        else not_found
        end
      end

      private

      def handle_get(request)
        if request.path_info == '/tasks'
          list_tasks
        elsif (match = ID_PATH.match(request.path_info))
          show_task(match[1])
        else
          not_found
        end
      end

      def handle_post(request)
        return not_found unless request.path_info == '/tasks'

        create_task(request)
      end

      def handle_patch(request)
        match = COMPLETE_PATH.match(request.path_info)
        return not_found unless match

        complete_task(match[1])
      end

      def list_tasks
        json_response(200, @repository.all.map { |task| serialize(task) })
      end

      def create_task(request)
        payload = parse_json(request)
        return bad_request('JSON inválido') if payload.nil?
        return unprocessable('id e title são obrigatórios') if blank?(payload['id']) || blank?(payload['title'])

        task = Domain::Task.new(id: payload['id'], title: payload['title'])
        @repository.save(task)
        json_response(201, serialize(task))
      end

      def show_task(id)
        task = @repository.find(id)
        return not_found unless task

        json_response(200, serialize(task))
      end

      def complete_task(id)
        task = @repository.find(id)
        return not_found unless task

        completed = task.complete
        @repository.save(completed)
        json_response(200, serialize(completed))
      end

      def blank?(value)
        value.to_s.empty?
      end

      def parse_json(request)
        body = request.body.read
        return {} if body.nil? || body.empty?

        JSON.parse(body)
      rescue JSON::ParserError
        nil
      end

      def serialize(task)
        { id: task.id, title: task.title, done: task.done }
      end

      def json_response(status, body)
        [status, { 'content-type' => 'application/json' }, [JSON.generate(body)]]
      end

      def bad_request(message)
        json_response(400, { error: message })
      end

      def unprocessable(message)
        json_response(422, { error: message })
      end

      def not_found
        json_response(404, { error: 'not found' })
      end
    end
  end
end
