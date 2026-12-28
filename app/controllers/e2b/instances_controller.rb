module E2b
  class InstancesController < BaseController
    before_action :set_instance, only: [:up]

    def up

    end

    private
    def set_instance
      @instance = Instance.find params[:id]
    end

  end
end
