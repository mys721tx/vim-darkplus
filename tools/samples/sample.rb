# frozen_string_literal: true

require "json"

module Library
  # A book with a title, an author and a year
  class Book
    attr_reader :title, :author, :year

    ISBN = /\A\d{3}-\d{10}\z/

    def initialize(title, author, year: 1900)
      @title = title
      @author = author
      @year = year
    end

    def recent?
      if @year >= 2000
        true
      elsif @year.nil?
        nil
      else
        false
      end
    end

    def to_s
      "#{@title} by #{@author}\n"
    end
  end
end

puts Library::Book.new("Dune", "Frank Herbert", year: 1965)
