class CreateUfs < ActiveRecord::Migration[8.0]
  def change
    create_table :ufs do |t|
      t.decimal :amount, precision: 7, scale: 2, null: false
      t.date :date, index: true, null: false

      t.timestamps
    end
  end
end
