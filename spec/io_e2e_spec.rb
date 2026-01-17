require_relative 'test_fixtures'
require_relative '../src/io_services'

RSpec.describe 'Sales Tax Calculator' do
  $tests.each do |test|
    it 'produces the expected receipt' do
      cart_items = parse_input_to_cart_item(test[:input])

      expect(generate_receipt(cart_items)).to eq(test[:output])
    end
  end
end
