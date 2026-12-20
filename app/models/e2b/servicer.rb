module E2b
  class Servicer < ApplicationRecord
    MODELS = TencentCloud::Ags::V20250920

    attribute :key, :string
    attribute :secret, :string

    encrypts :key, :secret

    def client
      return @client if defined? @client
      cre = TencentCloud::Common::Credential.new(key, secret)
      @client = MODELS::Client.new(cre, 'ap-guangzhou')
    end

    def list_clear
      req = MODELS::DescribeSandboxInstanceListRequest.new
      req.Filters = [MODELS::Filter.new('Status', ['STOPPED'])]

      resp = client.DescribeSandboxInstanceList(req)
      resp.InstanceSet.each do |i|
        system("agr instance delete #{i.InstanceId} -y")
        # clear(i.InstanceId)
      end
    end

    def clear(id)
      req = MODELS::StopSandboxInstanceRequest.new(id)
      client.StopSandboxInstance(req)
    end

  end
end
