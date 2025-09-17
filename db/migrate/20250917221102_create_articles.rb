class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.text :title
      t.text :description

      t.timestamps
    end
  end
end
