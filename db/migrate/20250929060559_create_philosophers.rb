class CreatePhilosophers < ActiveRecord::Migration[8.0]
  def change
    create_table :philosophers do |t|
      t.string :philosopher_first_name, null: false
      t.string :philosopher_last_name, null: false
      t.text :philosopher_short_bio
      t.date :philosopher_birth_year, null: false
      t.date :philosopher_death_year

      t.timestamps
    end
  end
end
