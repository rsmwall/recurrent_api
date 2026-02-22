class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions do |t|
      t.string :name
      t.decimal :price
      t.integer :payment_date
      t.boolean :active

      t.timestamps
    end
  end
end
