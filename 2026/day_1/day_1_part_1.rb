require_relative 'input.rb'

def three_most_common_ids(input)
  sorted = input.tally.sort_by {|key, value| -value}.to_h.keys
  top_3 = sorted[0...3].map(&:to_s).map(&:to_i)
  top_3.reduce {|acc, value| acc * value }
end

puts three_most_common_ids(INPUT)