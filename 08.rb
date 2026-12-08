require "./debug"

INPUT = if DEBUG
  <<~CODE
Seed: abcde
Password start: 60
Password length: 8
  CODE
else
  File.read(File.join(__dir__, "input", "08.txt"))
end

lines = INPUT.lines

SEED = lines[0].split(": ").last.strip
PASSWORD_START = lines[1].split(": ").last.strip.to_i # + 100000000000000 # step 2
PASSWORD_LENGTH = lines[2].split(": ").last.strip.to_i

ap SEED
ap PASSWORD_START
ap PASSWORD_LENGTH

step_n = 2
str = SEED + SEED[0]

while step_n <= PASSWORD_START + PASSWORD_LENGTH
  substr =  str[step_n - 1..((2 *step_n ) - 2)].reverse

  str += substr
  step_n += 1
end

ap str[PASSWORD_START - 1, PASSWORD_LENGTH]
