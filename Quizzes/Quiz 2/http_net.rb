# frozen_string_literal: true

require 'net/http'
require 'json'
require_relative 'entry'

def request(country)
  url = URI("http://universities.hipolabs.com/search?country=#{country}")
  Net::HTTP.get(url)
end

def parse(json)
  unfiltered = JSON.parse(json)
  entries = []
  unfiltered.each do |i|
    firstlink = i['web_pages'].first
    entries << Entry.new(i['name'], firstlink)
  end
  entries
end

print('Enter country: ')
country = gets.chomp
json = request(country)
parsed = parse(json)
parsed.each(&:to_s)
