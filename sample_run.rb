require_relative 'spec/test_fixtures'
require_relative 'src/io_services'

$tests.each_with_index do |test, index|
  puts "===== Test Case #{index + 1} ====="
  puts test[:input]
  cart_items = parse_input_to_cart_item(test[:input])
  puts "----- Expected Output -----"
  puts generate_receipt(cart_items)
end
