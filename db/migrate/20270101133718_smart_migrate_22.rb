class SmartMigrate22 < ActiveRecord::Migration[8.2]

  def change

    add_column :markdown_github_apps, :name, :string

  end

end
