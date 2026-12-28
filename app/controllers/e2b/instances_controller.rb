module E2b
  class InstancesController < BaseController
    before_action :set_instance, only: [:up]

    def up
      broadcast_action_to(
        @instance,
        action: :update,
        target: 'order_result',
        partial: 'success'
      )
    end

    private
    def set_instance
      @instance = Instance.find_by token: params[:id]
    end

  end
end
