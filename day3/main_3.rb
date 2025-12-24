# advent of code day 3A 2025: CODE GIVES CORRECT ANSWER

def get_joltage battery_bank
    # 1. find largest number as long as it is not the last
    puts battery_bank
    digits = battery_bank.chars
    digits_chopped = digits[0...-2]
    # 2. get max value and its index
    max1 = digits_chopped.max
    index = digits_chopped.index(max1)
	# 3. Retrieve all elements after the maximum value
    part2 = battery_bank.slice(index+1..-1).chars
    # 4. find the largest number in the sequence after the first
    max2 = part2.max #each_char.map { |ch| ch.to_i }.max
    return max1.to_s + max2.to_s
end 

total_joltage=0

IO.foreach("3-input.txt") {|battery_bank|
    this_bb_joltage = get_joltage(battery_bank)
    puts this_bb_joltage
    total_joltage += this_bb_joltage.to_i
}

puts "Total joltage: " + total_joltage.to_s