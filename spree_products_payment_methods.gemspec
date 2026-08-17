# encoding: UTF-8

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'spree_products_payment_methods/version'

Gem::Specification.new do |s|
  s.platform    = Gem::Platform::RUBY
  s.name        = 'spree_products_payment_methods'
  s.version     =  SpreeProductsPaymentMethods::VERSION
  s.summary     = 'Spree Commerce Products payment methods Extension (Be-Agile fork)'
  s.description = 'Spree Commerce Products payment methods Extension supporting Ruby 3.1, Rails 7.1 and Spree 4.10'
  s.author      = 'be agile Co., Ltd.'
  s.email       = 'develop@be-agile.jp'
  s.homepage    = 'https://github.com/be-agile/spree_products_payment_methods'
  s.required_ruby_version = '>= 3.1.4'
  s.licenses    = ['AGPL-3.0-or-later']
  s.files       = Dir['{app,config,db,lib}/**/*', 'LICENSE', 'README.md']
  s.require_path = 'lib'
  s.requirements << 'none'

  s.add_dependency 'spree', '= 5.3.6'
  s.add_dependency 'spree_admin', '= 5.3.6'
  s.add_dependency 'spree_storefront', '= 5.3.6'
  s.add_dependency 'spree_i18n', '>= 5.3.0'
  s.add_dependency 'deface'

  # @gem-override マーカーの差分確認に使う開発ツール
  s.add_development_dependency 'gem_override_marker'
end
