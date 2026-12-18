module E2b
  class Instance < ApplicationRecord
    attribute :uid, :string

    def sandbox
      E2B::Sandbox.connect(uid, api_key: Rails.app.creds.require(:e2b))
    end

    def preview_url
      "https://3000-#{uid}.ap-guangzhou.tencentags.com"
    end

    def self.create_ins
      sandbox = E2B::Sandbox.create(
        template: 'web',
        api_key: Rails.app.creds.require(:e2b),
        domain: 'ap-guangzhou.tencentags.com',
        secure: false,
        envs: {
          'RAILS_MASTER_KEY' => Rails.app.creds.require(:template_key)
        }
      )
      self.create(uid: sandbox.id)
    end

  end
end
