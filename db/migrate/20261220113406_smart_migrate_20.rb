class SmartMigrate20 < ActiveRecord::Migration[8.2]

  def change

    add_column :e2b_instances, :token, :string


    create_table :e2b_servicers, id: :uuid, default: "uuidv7()" do |t|
      t.string :key
      t.string :secret
      t.timestamps
    end unless table_exists? :e2b_servicers    
  end

end
