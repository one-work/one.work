module E2b
  class Instance < ApplicationRecord
    attribute :uid, :string
    attribute :title, :string
    attribute :timeout, :integer
    attribute :token, :string, default: -> { SecureRandom.alphanumeric(32) }, index: true
    attribute :path, :string

    belongs_to :user, class_name: 'Auth::User', optional: true

    before_save :init_sandbox, if: -> { uid.blank? }
    after_destroy_commit :kill_sandbox
    after_create_commit :run_opencode
    after_create_commit :init_github_project

    def init_sandbox
      sandbox = self.class.create_ins(timeout, token: token)
      self.uid = sandbox.id
    end

    def kill_sandbox
      E2B::Sandbox.kill(uid)
    end

    def sandbox
      E2B::Sandbox.connect(uid)
    end

    def run_opencode
      sandbox.commands.run(
        'opencode serve --hostname 0.0.0.0 --print-logs',
        background: true,
        user: 'root',
        cwd: '/rails',
        envs: {
          'OPENCODE_API_KEY' => Rails.app.creds.require(:opencode),
          'OPENCODE_MODEL' => 'opencode-go/kimi-k3.1-pro',
          'OPENCODE_PASSWORD' => token
        }
      )
    end

    def preview_url
      url = URI("https://3000-#{uid}.ap-guangzhou.tencentags.com#{path}")
      url.query = [url.query, "auth_token=#{user.auth_token}"].compact_blank.join('&')
      url.to_s
    end

    def dev_url
      _token = Base64.urlsafe_encode64("opencode:#{token}")
      "https://4096-#{uid}.ap-guangzhou.tencentags.com?auth_token=#{_token}"
    end

    def init_github_project
      app = GithubApp.find_by(name: 'one.work')
      token = app.get_token 'one-work-custom'
      client = Octokit::Client.new(access_token: token)
      client.fork('one-work-custom/template', organization: 'one-work-custom', name: uid, default_branch_only: true)
      url = "https://x-access-token:#{token}@github.com/one-work-custom/#{uid}.git"

      sandbox.commands.run(
        "git remote set-url origin #{url}",
        user: 'root',
        cwd: '/rails'
      )
    end

    def self.create_ins!(timeout = 3600, token: SecureRandom.alphanumeric(32))
      sandbox = create_ins(timeout, token: token)
      ins = self.create(uid: sandbox.id, token: token)
      ins.run_opencode
      sandbox
    end

    def self.create_ins(timeout = 3600, token:)
      E2B::Sandbox.create(
        template: 'web',
        secure: false,
        timeout: timeout,
        envs: {
          'RAILS_MASTER_KEY' => Rails.app.creds.require(:template_key),
          'POSTGRES_PASSWORD' => Rails.app.creds.option(:pg_pass, default: ENV['POSTGRES_PASSWORD']),
          'INSTANCE' => token
        }
      )
    end

  end
end
