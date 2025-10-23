class CreateAutores < ActiveRecord::Migration[8.0]
  def change
    create_table :autores do |t|
      t.string :nome, null: false
      t.string :cidade
      t.date :data_nascimento
      t.string :type

      t.timestamps
    end
  end
end
