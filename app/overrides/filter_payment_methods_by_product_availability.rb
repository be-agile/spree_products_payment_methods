# Spree 5.2.0では、_payment_methodsテンプレートがba_spreeエンジンでオーバーライドされ、
# render collectionを使用してループが削除されています。
# そのため、Defaceオーバーライドではなく、_payment_methodsテンプレート内で
# 直接フィルタリングロジックを適用します。
#
# ba_spree/app/views/spree/checkout/_payment_methods.html.erbの50行目:
# <%= render collection: checkout_available_payment_methods, partial: 'spree/checkout/payment_method', as: :method, locals: { selected_method: selected_method } %>
#
# この行を以下に変更することで、商品に応じた支払い方法のフィルタリングが適用されます:
# <%= render collection: (checkout_available_payment_methods.to_a & @order.availiable_products_payment_methods.to_a), partial: 'spree/checkout/payment_method', as: :method, locals: { selected_method: selected_method } %>

# TODO: ba_spreeテンプレートを修正して、この機能を統合する
