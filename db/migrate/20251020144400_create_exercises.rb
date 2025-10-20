class CreateExercises < ActiveRecord::Migration[8.0]
  def change
    create_table :exercises do |t|
      t.string :title
      t.text :description
      t.json :questions

      t.timestamps
    end
  end
end
