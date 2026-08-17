module Spree
  class ProductsPaymentMethod < ActiveRecord::Base
    belongs_to :product, class_name: 'Spree::Product', foreign_key: 'product_id', inverse_of: :products_payment_methods
    belongs_to :payment_method, class_name: 'Spree::PaymentMethod', foreign_key: 'payment_method_id'
  end
end
