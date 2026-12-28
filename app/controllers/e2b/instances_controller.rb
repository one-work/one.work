module E2b
  class InstancesController < BaseController
    before_action :set_instance, only: [:up]
    skip_forgery_protection only: [:up]

    def up
      Turbo::StreamsChannel.broadcast_action_to(
        @instance,
        action: :update,
        target: 'instance_dev_button',
        partial: 'instance_panel_ready',
        locals: { model: @instance }
      )
      head :ok
    end

    private
    def set_instance
      @instance = Instance.find_by token: params[:id]
    end

  end
end
