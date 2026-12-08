require "amazing_print"
require "debug"

DEBUG = ENV["DEBUG"] == "true"

def print(msg)
  if DEBUG
    ap msg
  end
end
