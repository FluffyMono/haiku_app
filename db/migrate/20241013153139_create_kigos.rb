class CreateKigos < ActiveRecord::Migration[7.2]
  def change
    create_table :kigos do |t|
      t.string :word, null: false
      t.integer :season

      t.timestamps
    end
    add_index :kigos, :word, unique: true
  end
end
