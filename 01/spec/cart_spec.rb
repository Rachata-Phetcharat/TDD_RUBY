require_relative '../lib/cart'
RSpec.describe Cart do
  it 'Given empty item, total amount should be 0' do
    cart = Cart.new([])
    expect(cart.total_amount).to eq(0)
  end

  it 'Given one item with price 10, total amount should be 10' do
    cart = Cart.new([Item.new(price: 10, name: 'Apple')])

    expect(cart.total_amount).to eq(10)
  end

  it 'Given two items with price 500 and 100, total amount should be 600' do
    cart = Cart.new([
      Item.new(price: 500, name: 'Banana'),
      Item.new(price: 100, name: 'Orange')
    ])

    expect(cart.total_amount).to eq(600)
  end

  it 'Given two items with price 600 and 600, discounted total amount should be 1,080' do
    cart = Cart.new([
      Item.new(price: 600, name: 'Banana'),
      Item.new(price: 600, name: 'Orange')
    ])

    expect(cart.total_amount).to eq(1080)
  end

  it 'Given one item with price -10, should raise ArgumentError' do
    expect { Item.new(price: -10, name: 'Invalid Item').price }.to raise_error(ArgumentError, "Price cannot be negative")
  end

  it 'Given one item with empty name, should raise ArgumentError' do
    expect { Item.new(price: 10, name: '').name }.to raise_error(ArgumentError, "Name cannot be empty")
  end
end