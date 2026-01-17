# Subscribe Code Challenge

It was fun, but somewhat weird to figure the 0.05 rounding logic.

I used the full 4 hours to finish writing this README and structuring the tests and sample_run.rb.

Here are the guidelines I used for developing this code challenge:
- It should be easy to run and understand
- Should only focus on the given requirements and not spend time trying to delivery value where it may not exist
- Should be somewhat easy to maintain with at least some amount of structure
  - I did it for IO since that can be changed easily
  - I did for CartItems because it could escalate and add more logic
  - I did for tax exempt logic since it'll most certainly get bigger and complex
    - Though taxes should eventualy become a separate module from the Cart, Products and Payment domains

> I used IA to refactor my logic and structure into what I wanted it to look like at some points and for the lines above explaining how to run this project and whatnot

## Install Dependencies

I used BigDecimal for precise float operations and rspec for a sample test

```bash
bundle install
```

## Run Sample
To ouput the sample I/O

```bash
ruby sample_run.rb
```

## Run Tests
To make sure the sample I/O is a perfect match

```bash
bundle exec rspec
```

## Project Structure

| File | Description |
|------|-------------|
| `src/cart_item.rb` | Value object for cart items with tax calculations |
| `src/check_exempted_product.rb` | Service to check if a product is tax-exempt (food, books, medicine) |
| `src/io_services.rb` | Input parsing and receipt generation |
| `src/global_constants.rb` | Tax rate constants |
| `spec/test_fixtures.rb` | Test input/output fixtures |
| `spec/io_e2e_spec.rb` | RSpec test suite |
| `sample_run.rb` | Demo script that runs all test cases |
