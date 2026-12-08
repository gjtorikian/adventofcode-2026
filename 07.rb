require "./debug"

INPUT = if DEBUG
  <<~CODE
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
  CODE
else
  File.read(File.join(__dir__, "input", "07.txt"))
end

SHOVEL = "SHOVEL".freeze

MAPPINGS = {}
# A name can have more than one rule, so these are lists, not hashes.
DISTANCES = [] # [name, [dx, dy], from]
BETWEENS = [] # [name, between1, between2]

def midpoint(point_1, point_2)
  x1, y1 = point_1
  x2, y2 = point_2

  [(x1 + x2) / 2, (y1 + y2) / 2]
end

INPUT.lines.each do |line|
  if /([A-Z]+) is at (\d+),(\d+)/ =~ line
    name = $~[1]
    x = $~[2].to_i
    y = $~[3].to_i
    MAPPINGS[name] = [x, y]
  elsif /([A-Z]+) is ([\+\-]\d+),([\+\-]\d+) from ([A-Z]+)/ =~ line
    name = $~[1]
    dx = $~[2].to_i
    dy = $~[3].to_i
    from = $~[4]
    DISTANCES << [name, [dx, dy], from]
  elsif /([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/ =~ line
    name = $~[1]
    between1 = $~[2]
    between2 = $~[3]
    BETWEENS << [name, between1, between2]
  else
    raise "Unrecognized line format: #{line}"
  end
end

# Apply each rule that has known inputs. Repeat until SHOVEL has a location.
# Rules that refer to an unknown name stay unused.
until MAPPINGS[SHOVEL]
  found = false

  DISTANCES.each do |name, (dx, dy), from|
    next if MAPPINGS[name] || !MAPPINGS[from]

    x, y = MAPPINGS[from]
    MAPPINGS[name] = [x + dx, y + dy]
    found = true
  end

  BETWEENS.each do |name, between1, between2|
    next if MAPPINGS[name] || !MAPPINGS[between1] || !MAPPINGS[between2]

    MAPPINGS[name] = midpoint(MAPPINGS[between1], MAPPINGS[between2])
    found = true
  end

  raise "Cannot find #{SHOVEL}" unless found
end

puts MAPPINGS[SHOVEL].join(",")
