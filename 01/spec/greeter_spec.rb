# frozen_string_literal: true

require_relative '../lib/greeter'

RSpec.describe Greeter do
  # it 'calculates correctly when number >= 1000 and item >= 3' do
  #   greeter = Greeter.new
  #   result = greeter.calculator(1000, 3)
  #   expect(result).to eq([100, 4]) # number / 10 and item + 1
  # end

  # it 'calculates correctly when number >= 1000 but item < 3' do
  #   greeter = Greeter.new
  #   result = greeter.calculator(1000, 2)
  #   expect(result).to eq([100, 2]) # number / 10 and item as is
  # end

  # it 'returns the number as is when it is less than 1000' do
  #   greeter = Greeter.new
  #   result = greeter.calculator(500, 2)
  #   expect(result).to eq([500, 2]) # number as is and item as is
  # end

  # it 'calculates correctly when item >= 3 but number < 1000' do
  #   greeter = Greeter.new
  #   result = greeter.calculator(500, 3)
  #   expect(result).to eq([500, 4]) # number as is and item + 1
  # end
end
