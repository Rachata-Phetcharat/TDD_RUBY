class Item
 
  def initialize(price:, name:)
    @price = price
    @name = name
  end

  def price
    prict = @price

    if prict < 0
      raise ArgumentError, "Price cannot be negative"
    end

    prict
  end

  def name
    name = @name

    if name.nil? || name.strip.empty?
      raise ArgumentError, "Name cannot be empty"
    end

    name
  end

end