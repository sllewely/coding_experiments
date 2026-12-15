# robot traveling waypoints which always follow this sequence: roygbv
# dist to next waypoint:

@dist_map = {
  ['r', 'o'] => 1,
  ['r', 'y'] => 2,
  ['r', 'g'] => 3,
  ['r', 'b'] => 4,
  ['r', 'v'] => 5,
  ['r', 'r'] => 6,
  # ...
}

# or
# - start + end.  if <= 0 then + 6

@letter_map = {
  'r' => 0,
  'o' => 1,
  'y' => 2,
  'g' => 3,
  'b' => 4,
  'v' => 5,
}



### pt 1 soln
def traverse(line)

  curr = 'r'
  dist = 0
  line.chars do |c|
    diff = @letter_map[c] - @letter_map[curr]
    if diff <= 0
      diff += 6
    end
    curr = c
    dist += diff
    # puts "#{c} #{dist}"
  end
  dist
end


line = File.foreach('input.txt').first

puts traverse(line)

##########################
# part 2 is mostly just simple math.  I get the counts and basically add the transition difference from one color to another
# plus 6 * (the count of that color -1)

def soln2(line)
  letter_count = Hash.new(0)

  line.chars do |c|
    letter_count[c] += 1
  end

  letter_count
end

puts soln2(line)