module Spree
  module Core
    module ControllerHelpers
      module StrongParametersPpmDecorator
        # @gem-override spree_core-5.3.6/lib/spree/core/controller_helpers/strong_parameters.rb#permitted_product_attributes
        # @see https://github.com/be-agile/giga-repeat/commit/051fe2e2c01d36f5c85cee7f2033e8f90a7b3e7c
        # 商品ごとの利用可能決済方法 payment_method_ids を許可属性に追加する。
        def permitted_product_attributes
          super + [
            payment_method_ids: []
          ]
        end
      end
    end
  end
end
::Spree::Core::ControllerHelpers::StrongParameters.prepend(
  Spree::Core::ControllerHelpers::StrongParametersPpmDecorator
)
