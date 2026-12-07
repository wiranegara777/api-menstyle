class CreateCustomerOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :customer_order_items do |t|
      t.references :customer_order, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :quantity, null: false, default: 1
      t.decimal :price, precision: 12, scale: 2, null: false
      t.decimal :sub_total, precision: 12, scale: 2, null: false

      t.timestamps
    end
  end
end
