class SmartMigrate21 < ActiveRecord::Migration[8.2]

  def change

    add_column :e2b_instances, :path, :string

  end

end
