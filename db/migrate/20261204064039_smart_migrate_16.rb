class SmartMigrate16 < ActiveRecord::Migration[8.2]

  def change

    add_column :ui_docs, :path, :string

  end

end
