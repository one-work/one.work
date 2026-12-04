class SmartMigrate15 < ActiveRecord::Migration[8.2]

  def change

    add_column :auth_app_views, :official, :boolean
    add_column :auth_app_views, :position, :integer


    add_column :auth_apps, :official, :boolean


    add_column :print_template_items, :expr, :string


    add_column :print_templates, :global, :boolean


    create_table :ui_docs, id: :uuid, default: "uuidv7()" do |t|
      t.string :markdown
      t.string :title
      t.string :html
      t.string :identifier
      t.string :controller_name
      t.string :action_name
      t.string :note
      t.datetime :synced_at
      t.timestamps
    end unless table_exists? :ui_docs    
  end

end
