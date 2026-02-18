# frozen_string_literal: true

require 'net/http'
require_relative 'entry'

def request(country)
  url = URI("http://universities.hipolabs.com/search?country=#{country}")
  Net::HTTP.get(url)
end

def parse(json)

end

print('Enter country: ')
country = gets.chomp
json = request(country)
parsed = parse(json)
