class AddReferencesToPosts < ActiveRecord::Migration[7.2]
  def change
    add_reference :posts, :kigo, foreign_key: true, null: false
  end
end
