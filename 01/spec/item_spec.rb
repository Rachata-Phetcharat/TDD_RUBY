require_relative '../lib/item'
RSpec.describe Item do
  it 'Given two items, extra item 0' do
    cart = Cart.new([
      Item.new(price: 600, name: 'Banana'),
      Item.new(price: 600, name: 'Orange')
    ])

    expect(cart.extra_item_count).to eq(0)
  end

  it 'Given three items, extra item 1' do
    cart = Cart.new([
      Item.new(price: 100, name: 'Banana'),
      Item.new(price: 200, name: 'Orange'),
      Item.new(price: 300, name: 'Grapes')
    ])

    expect(cart.extra_item_count).to eq(4)
  end

  it 'Given five items ,extra item 1' do
    cart = Cart.new([
      Item.new(price: 100, name: 'Banana'),
      Item.new(price: 200, name: 'Orange'),
      Item.new(price: 300, name: 'Grapes'),
      Item.new(price: 400, name: 'Mango'),
      Item.new(price: 500, name: 'Pineapple')
    ])

    expect(cart.extra_item_count).to eq(6)
  end

  it 'Given one item with price -10, should raise ArgumentError' do
    expect { Item.new(price: -10, name: 'Invalid Item').price }.to raise_error(ArgumentError, "Price cannot be negative")
  end

  it 'Given one item with empty name, should raise ArgumentError' do
    expect { Item.new(price: 10, name: '').name }.to raise_error(ArgumentError, "Name cannot be empty")
  end
end