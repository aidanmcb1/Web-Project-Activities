require_relative './people/user_hub'
require_relative './post'

PATTERN_NAME = //
PATTERN_EMAIL = //
PATTERN_PHONE = //

def input_with_validation(prompt, pattern)
  input = nil
  until input =~ pattern
    puts prompt
    input = gets.chomp
  end
  input
end

def create_user(users)
  fname, lname, email, phone = nil
  fname = input_with_validation 'Enter your first name:', PATTERN_NAME

  user = People::UserHub.new(fname,lname,email,phone)
  5.times { |x| user.add_post("User post#{x+1}") }
  users << user
end

def delete_user(users)
  print 'Enter user email to delete: '
  …
end

def update_user(users)
  print 'Enter user email to update:'
  …
end

def print_all_users(users)
  puts "\nAll users:"
  …
end

def print_users_with_posts(users)
  puts "\nUsers with posts:"
  …
end

def show_menu
  puts '1) Create a user 2) Delete a user 3) Update a user '
  puts '4) Print all users 5) Print users with their posts'
  puts '6) End'
  print 'Enter your choice: '
end

users = []

loop do
  show_menu
  choice = gets.chomp.to_i
  case choice

  end
end