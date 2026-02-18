# frozen_string_literal: true

class Entry

  attr_accessor :university, :url

  def initialize(university, url)
    @university = university
    @url = url
  end

  def to_s
    puts("School: #{@university} URL: #{@url}")
  end
end
