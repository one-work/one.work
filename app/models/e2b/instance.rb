module E2b
  class Instance < ApplicationRecord
    attribute :uid, :string
    attribute :title, :string
    attribute :timeout, :integer
    attribute :token, :string, default: -> { SecureRandom.alphanumeric(32) }

    belongs_to :user, class_name: 'Auth::User', optional: true

    before_save :init_sandbox, if: -> { uid.blank? }

    def init_sandbox
      sandbox = self.class.create_ins(timeout, pass: token)
      self.uid = sandbox.id
    end

    def sandbox
      E2B::Sandbox.connect(uid)
    end

    def preview_url
      "https://3000-#{uid}.ap-guangzhou.tencentags.com"
    end

    def dev_url
      "https://4096-#{uid}.ap-guangzhou.tencentags.com"
    end

    def self.create_ins!(timeout = 3600, pass: SecureRandom.alphanumeric(32))
      sandbox = create_ins(timeout, pass: pass)
      self.create(uid: sandbox.id, token: pass)
    end

    def self.create_ins(timeout = 3600, pass:)
      sandbox = E2B::Sandbox.create(
        template: 'web',
        secure: false,
        timeout: timeout,
        envs: {
          'RAILS_MASTER_KEY' => Rails.app.creds.require(:template_key),
          'OPENCODE_API_KEY' => Rails.app.creds.require(:opencode),
          'OPENCODE_MODEL' => 'opencode-go/kimi-k3.1-pro',
          'OPENCODE_PASSWORD' => pass
        }
      )
      sandbox.commands.run('opencode serve --hostname 0.0.0.0', background: true, timeout: 0)
      sandbox
    end

  end
end
