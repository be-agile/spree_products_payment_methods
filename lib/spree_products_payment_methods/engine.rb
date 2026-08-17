module SpreeProductsPaymentMethods
  class Engine < Rails::Engine
    require 'spree/core'
    isolate_namespace SpreeProductsPaymentMethods
    engine_name 'spree_products_payment_methods'

    initializer 'spree_products_payment_methods.autoloader' do |app|
      if Rails.autoloaders.zeitwerk_enabled?
        Rails.autoloaders.main.ignore("#{root}/app/overrides")
      end
    end

    def self.activate
      Dir.glob(File.join(File.dirname(__FILE__), '../../app/**/*_decorator*.rb')) do |c|
        Rails.configuration.cache_classes ? require(c) : load(c)
      end
    end

    config.after_initialize do
      Rails.application.config.spree_admin.product_form_partials << 'spree/admin/products/payment_methods_checkbox'
    end

    config.to_prepare(&method(:activate).to_proc)
  end
end
