class SmartMigrate14 < ActiveRecord::Migration[8.2]

  def change

    add_column :org_organs, :printer_aims_count, :integer
    add_column :org_organs, :printer_online, :boolean
    add_column :org_organs, :auto_prepare, :boolean


    add_column :print_template_items, :align, :string

  end

end
