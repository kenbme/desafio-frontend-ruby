class TaskCardFieldComponent < ViewComponent::Base
  def initialize(label:, value:, data_target:)
    @label = label
    @value = value
    @data_target = data_target
  end
end
