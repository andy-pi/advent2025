# advent of code day 1A 2025: CODE GIVES CORRECT ANSWER

dial_position = 50
count_of_zero = 0

IO.foreach("1-input.txt") {|rotate|
    direction = rotate[0]
    rotate = Integer(rotate[1..-1])

    # ignore multiple rotations of the dial
    if rotate > 99
        rotate = rotate % 100
    end

    if direction == "L"
        dial_position = dial_position - rotate
        if dial_position < 0 
			dial_position = 100 + dial_position
		end
		if dial_position > 99 
			dial_position = dial_position - 100
        end
    else
        dial_position = dial_position + rotate
		if dial_position < 0
			dial_position = 100 + dial_position
        end
		if dial_position > 99 
			dial_position = dial_position - 100
        end
    end

    if dial_position == 0
		count_of_zero += 1
    end
    
}

puts "COUNT OF ZERO: #{count_of_zero}"