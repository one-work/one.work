module E2b
  class Instance < ApplicationRecord
    attribute :uid, :string
    attribute :title, :string
    attribute :timeout, :integer

    belongs_to :user, class_name: 'Auth::User', optional: true

    def sandbox
      E2B::Sandbox.connect(uid)
    end

    def preview_url
      "https://3000-#{uid}.ap-guangzhou.tencentags.com"
    end

    def dev_url
      "https://4096-#{uid}.ap-guangzhou.tencentags.com"
    end

    def self.create_ins(timeout = 3600)
      sandbox = E2B::Sandbox.create(
        template: 'web',
        secure: false,
        timeout: timeout,
        envs: {
          'RAILS_MASTER_KEY' => Rails.app.creds.require(:template_key),
          'OPENCODE_API_KEY' => Rails.app.creds.require(:opencode),
          'OPENCODE_MODEL' => 'opencode-go/kimi-k3.1-pro'
        }
      )
      self.create(uid: sandbox.id)
    end

  end
end
