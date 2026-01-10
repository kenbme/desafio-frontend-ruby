require "net/http"
require "json"

class DesafioController < ApplicationController
  def index
    @task = Task.new({ title: "Usuário não sincronizado" })
  end

  def sync_user
    user = get_user(1)
    task = get_task_from_user(user)
    render json: task
  end

  private

  def get_user(id)
    uri = URI.parse("https://jsonplaceholder.typicode.com/users/#{id}")
    response = Net::HTTP.get_response(uri)

    unless response.is_a?(Net::HTTPSuccess)
      raise StandardError, "Erro ao consumir API externa"
    end

    JSON.parse(response.body)
  end

  def get_task_from_user(user)
    task = Task.new

    task.external_user_name = user["username"]
    task.external_company = user.dig("company", "name")
    task.external_city = user.dig("address", "city")
    task.completed = false
    task.title = "Usuário sincronizado"

    task
  end
end
