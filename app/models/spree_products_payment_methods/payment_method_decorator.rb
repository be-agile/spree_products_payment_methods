module SpreeProductsPaymentMethods
  module PaymentMethodDecorator
    def self.prepended(base)
      base.has_many :products_payment_methods, class_name: 'Spree::ProductsPaymentMethod', foreign_key: 'payment_method_id'
      base.has_many :products, through: :products_payment_methods, source: :product
    end
  end
end

Spree::PaymentMethod.prepend(SpreeProductsPaymentMethods::PaymentMethodDecorator)
