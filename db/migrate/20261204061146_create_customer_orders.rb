class CreateCustomerOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :customer_orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.text :shipment_street_address, null: false
      t.string :shipment_city, null: false
      t.string :shipment_postal_code, null: false
      t.text :shipment_note, null: false
      t.decimal :total, precision: 12, scale: 2, null: false
      t.decimal :item_sub_total, precision: 12, scale: 2, null: false
      t.decimal :shipment_discount, precision: 12, scale: 2, default: 0
      t.decimal :shipment_method_fee, precision: 12, scale: 2, null: false
      t.decimal :payment_method_fee, precision: 12, scale: 2, default: 0
      t.string :shipment_method, null: false
      t.string :payment_method, null: false
      t.json :payment_method_response

      t.timestamps
    end
  end
end
