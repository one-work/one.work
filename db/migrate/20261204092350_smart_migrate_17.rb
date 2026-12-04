class SmartMigrate17 < ActiveRecord::Migration[8.2]

  def change

    remove_column :ui_docs, :identifier, :string

  end

end
