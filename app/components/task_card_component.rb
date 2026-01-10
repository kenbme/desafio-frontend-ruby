class TaskCardComponent < ViewComponent::Base
  def initialize(task:)
    @task = task
  end
end
