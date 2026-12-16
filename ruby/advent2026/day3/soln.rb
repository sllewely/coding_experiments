



@forest = []

File.foreach('input.txt').with_index do |line, i|

  @forest << line.chomp.chars

end


# puts @forest.inspect


## pt 1
# consider each point.  grow squares out from there to test the number of squares

@y_height = @forest.size
@x_height = @forest.first.size

def tree?(x, y)
  @forest[y][x] == '#'
end

def expand_from(x, y)
  return 0 unless tree?(x, y)
  expand = 1
  count = 0
  while x + expand < @x_height && y + expand < @y_height
    count += 1 if tree?(x + expand, y) && tree?(x + expand, y + expand) && tree?(x, y + expand)
    expand += 1
  end
  count
end

def count_regularities(forest)
  count = 0
  @forest.each_with_index do |row, y|
    row.each_with_index do |cell, x|
      count += expand_from(x, y)
    end
  end
  count
end

count = count_regularities(@forest)

puts count

# nice one shot


