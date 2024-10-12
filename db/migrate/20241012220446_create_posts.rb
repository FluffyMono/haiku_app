class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.string :line_top
      t.string :line_middle
      t.string :line_bottom
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
