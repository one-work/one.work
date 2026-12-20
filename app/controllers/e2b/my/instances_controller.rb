module E2b
  class My::InstancesController < My::BaseController
    before_action :set_instance, only: [:show, :edit, :update, :destroy, :actions]
    before_action :set_new_instance, only: [:new, :create]

    def index
      @instances = Instance.where(user_id: current_user.id).order(id: :desc).page(params[:page])
    end

    def create
      @instance.save
    end

    private
    def set_instance
      @instance = Instance.where(user_id: current_user.id).find params[:id]
    end

    def set_new_instance
      @instance = Instance.new(instance_params)
    end

    def instance_params
      p = params.fetch(:instance, {}).permit(
        :timeout
      )
      p.with_defaults! timeout: 60
      p.merge! user_id: current_user.id
    end

  end
end
