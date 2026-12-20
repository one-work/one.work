class SmartMigrate19 < ActiveRecord::Migration[8.2]

  def change

    add_belongs_to :e2b_instances, :user, type: :uuid
    add_column :e2b_instances, :title, :string
    add_column :e2b_instances, :timeout, :integer

  end

end
