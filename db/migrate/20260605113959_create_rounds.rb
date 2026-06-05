class CreateRounds < ActiveRecord::Migration[8.1]
  def change
    create_table :rounds do |t|
      t.references :league, null: false, foreign_key: true
      t.integer :number, null: false

      t.timestamps
    end

    add_index :rounds, [:league_id, :number], unique: true
  end
end
