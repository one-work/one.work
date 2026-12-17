class SmartMigrate18 < ActiveRecord::Migration[8.2]

  def change

    create_table :e2b_instances, id: :uuid, default: "uuidv7()" do |t|
      t.string :uid
      t.timestamps
    end unless table_exists? :e2b_instances    

    add_column :print_printers, :encoding, :string


  end

end
