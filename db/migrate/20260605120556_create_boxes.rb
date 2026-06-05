class CreateBoxes < ActiveRecord::Migration[8.1]
  def change
    create_table :boxes do |t|
      t.references :round, null: false, foreign_key: true
      t.integer :number, null: false

      t.timestamps
    end

    add_index :boxes, [:round_id, :number], unique: true

    create_table :box_users do |t|
      t.references :box, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :box_users, [:box_id, :user_id], unique: true
  end
end
