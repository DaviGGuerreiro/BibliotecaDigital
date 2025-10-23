class CreateUsuarios < ActiveRecord::Migration[8.0]
  def change
    create_table :usuarios do |t|
      t.string :email,null: false
      t.string :passaword_digest,null: false

      t.index :email, unique:true
      t.timestamps
    end
  end
end
