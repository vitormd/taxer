# This is a simple value object for representing a Cart item
# It encapsulates all logic related to taxes and pricing

require 'bigdecimal'

require_relative 'check_exempted_product'
require_relative 'global_constants'

class CartItem
  attr_reader :quantity, :imported, :name, :price

  def initialize(name:, price:, quantity:, imported:)
    @name = name
    @price = price
    @quantity = quantity
    @imported = imported
  end

  def basic_tax
    @basic_tax ||= CheckExemptedProduct.call(name) ? 0 : price * BASIC_TAX_RATE
  end

  def import_tax
    @import_tax ||= imported ? price * IMPORT_TAX_RATE : 0
  end

  def total_tax
    @total_tax ||= (BigDecimal(basic_tax + import_tax) / 0.05).ceil * BigDecimal("0.05")
  end

  def total_price
    @total_price ||= price + total_tax
  end
end
