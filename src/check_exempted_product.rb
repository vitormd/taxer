# This follows a service object pattern to check if a product is exempted from basic tax

require_relative 'global_constants'

class CheckExemptedProduct
  FOOD_WORDS = %w[chocolate candy sandwich chips soda burger]
  MEDICINE_WORDS = %w[pills vacine medicine tablet cough\ syrup]
  BOOK_WORDS = %w[book]

  def initialize(product_name)
    @product_name = product_name.downcase
  end

  def self.call(product_name)
    new(product_name).exempted?
  end

  def exempted?
    (FOOD_WORDS + MEDICINE_WORDS + BOOK_WORDS).any? { |word| @product_name.include?(word) }
  end
end
