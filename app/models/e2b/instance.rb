module E2b
  class Instance < ApplicationRecord
    attribute :uid, :string

    def sandbox
      Sandbox.connect(uid, api_key: Rails.app.creds.require(:e2b))
    end

    def self.create_ins
      sandbox = E2B::Sandbox.create(
        template: 'web',
        api_key: Rails.app.creds.require(:e2b),
        domain: 'ap-guangzhou.tencentags.com'
      )
      self.create(uid: sandbox.id)
    end

  end
end
