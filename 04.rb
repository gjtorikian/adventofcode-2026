require "./debug"

RED = "r"
ORANGE = "o"
YELLOW = "y"
GREEN = "g"
BLUE = "b"
VIOLET = "v"

Q = "?"

def longest_repeating_pattern(str)

  # Match any substring (.+?) followed by one or more consecutive repeats (\1+)
  matches = str.scan(/(?=([roygbv]+?)\1+)/).flatten

  if matches.empty?
    return { pattern: str, count: (str.length / 2).floor + 1 }
  end

  # Find the longest repeating unit (ignoring single-char repeats if multi-char exists,
  # or prioritizing longest base pattern)
  pattern = matches.max_by(&:length)

  # Count how many times it repeats consecutively at its longest streak
  max_streak = str.scan(/(?:#{Regexp.escape(pattern)})+/).max_by(&:length)
  count = max_streak.length / pattern.length

  { pattern: pattern, count: count }
end

print longest_repeating_pattern("o??v???y")
