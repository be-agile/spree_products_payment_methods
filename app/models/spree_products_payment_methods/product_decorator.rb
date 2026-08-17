module SpreeProductsPaymentMethods
  module ProductDecorator
    def self.prepended(base)
      base.has_many :products_payment_methods, class_name: 'Spree::ProductsPaymentMethod', foreign_key: 'product_id', inverse_of: :product
      base.has_many :payment_methods, through: :products_payment_methods, source: :payment_method
    end

    def available_payment_methods
      payment_methods.presence || Spree::PaymentMethod.available
    end
  end
end

Spree::Product.prepend(SpreeProductsPaymentMethods::ProductDecorator)
