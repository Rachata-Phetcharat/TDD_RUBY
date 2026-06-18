# frozen_string_literal: true

class Greeter
  def calculator (price, item)
    
    if price >= 1000 && item >= 3
      price = price / 10
      item = item + 1
      return [price, item]
    elsif price >= 1000
      price = price / 10
      return [price, item]
    elsif item >= 3
      item = item + 1
      return [price, item]
    else
      return [price, item]
    end
  end

end
