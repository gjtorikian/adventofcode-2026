DEBUG = ENV["DEBUG"] == "true"
INPUT = if DEBUG
  <<~MAP
#.###
.##.#
##.##
.#.#.
.##.#
  MAP
else
  File.read(File.join(__dir__, "input", "03.txt"))
end

MAP = INPUT.split("\n")
MAP_HEIGHT = MAP.size - 1

TREE = "#"
GROUND = "."

def print(msg)
  if DEBUG
    puts msg
  end
end

found = 0
MAP.each_with_index do |row, row_index|
  # we don't care about finding squares after the last line...because we can't
  next if row_index == MAP_HEIGHT

  row_chars = row.chars
  row_length = row_chars.size

  x = 0
  y = 0

  row_chars.each_with_index do |col, col_index|
    if col == TREE
      print "Found initial tree at row #{row_index}, col #{col_index}!"
      x = col_index
      y = row_index

      while (x += 1) < row_length
        print "Checking position row #{row_index}, col #{x}"

        # we found another tree on this row!
        if MAP[y][x] == TREE
          print "Found next tree at row #{row_index}, col #{x}!"

          horizontal_diff = x - col_index
          print "Diff gap: #{horizontal_diff}"

          # we're past the lower boundary of the map
          expected_line = y + horizontal_diff
          break if expected_line > MAP_HEIGHT

          print "Checking expected line: #{expected_line}, col: #{col_index}"
          print "Checking expected line: #{expected_line}, col: #{horizontal_diff}"
          print "MAP[#{expected_line}][#{col_index}]: #{MAP[expected_line][col_index]}"
          print "MAP[#{expected_line}][#{horizontal_diff}]: #{MAP[expected_line][horizontal_diff]}"

          if MAP[expected_line][col_index] == TREE && MAP[expected_line][x] == TREE
            found += 1
          end
        end
      end
    end
  end
end

puts "Found: #{found}"
