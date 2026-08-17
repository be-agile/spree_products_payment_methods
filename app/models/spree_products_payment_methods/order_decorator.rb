module SpreeProductsPaymentMethods
  module OrderDecorator
    def availiable_products_payment_methods
      payment_method_ids = products.map { |p| p.available_payment_methods.pluck(:id) }.reduce(:&)
      Spree::PaymentMethod.where(id: payment_method_ids) || Spree::PaymentMethod.available
    end
  end
end

Spree::Order.prepend(SpreeProductsPaymentMethods::OrderDecorator)
