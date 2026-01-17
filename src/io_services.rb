require 'bigdecimal'

require_relative 'cart_item'

def parse_input_to_cart_item(input_text)
  # Clean text and split single or double new lines into items
  input_text.strip.split(/\n\n?/).map do |item|
    regex_match = item.match(/^(\d+) (imported )?(.+) at (\d+\.\d\d)/i)

    CartItem.new(
      quantity: regex_match[1].to_i,    # (\d+)
      imported: !!regex_match[2],       # (imported )?
      name: regex_match[3],             # (.+)
      price: BigDecimal(regex_match[4]) # (\d+\.\d\d)
    )
  end
end

def generate_receipt(cart_items)
  total = 0
  total_taxes = 0
  result = "\n"

  cart_items.each do |item|
    result += "#{item.quantity} #{'imported ' if item.imported}#{item.name}: #{format('%.2f', (item.price + item.total_tax) * item.quantity)}\n\n"
    total += item.price * item.quantity
    total_taxes += item.total_tax * item.quantity
  end

  result += "Sales Taxes: #{format('%.2f', total_taxes)}\n\n"
  result += "Total: #{format('%.2f', (total + total_taxes))}\n\n"
end
