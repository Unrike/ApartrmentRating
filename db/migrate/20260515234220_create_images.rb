class CreateImages < ActiveRecord::Migration[8.1]
  def change
    create_table :images do |t|
      t.string :title
      t.text :description

      t.timestamps
    end
  end
end
