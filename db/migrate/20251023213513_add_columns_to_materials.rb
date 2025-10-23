class AddColumnsToMaterials < ActiveRecord::Migration[8.0]
  def change
    add_column :materials, :type, :string

    add_column :materials, :isbn, :string
    add_column :materials, :pages, :integer

    add_column :materials, :doi, :string

    add_column :materials, :duration, :integer

    add_index :materials, :isbn, unique: true
    add_index :materials, :doi, unique: true
  end
end
