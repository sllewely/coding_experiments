
# input is list of container ids
# contraptions, gizmos, apparatuses

# find the 3 most common ids and multiply together

@id_counts = Hash.new(0)

File.foreach('input.txt').with_index do |line, i|

  id = line.chomp
  @id_counts[id] += 1

end

#####
# pt 1 soln
#####

# puts @id_counts
# puts @id_counts.sort_by { |(k, v)| v }.reverse.take(3).map(&:first)
ids = @id_counts.sort_by { |(k, v)| v }.reverse.take(3).map(&:first).map(&:to_i)
mult = ids.reduce(1) { |a, id| a * id}
puts mult

#####
# pt 2 soln
#####

# puts @id_counts
# puts @id_counts.sort_by { |(k, v)| v }.reverse.take(3).map(&:first)
ids = @id_counts.sort_by { |(k, v)| v }.take(3).map(&:first).map(&:to_i)

mult = ids.reduce(1) { |a, id| a * id}
puts mult