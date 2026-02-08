require_relative './people/user_hub'
require_relative './post'

PATTERN_NAME = /^[A-Z][A-Za-z]{3,}$/.freeze
PATTERN_EMAIL = /^[A-Za-z]{1,}.[0-9]{1,}@osu.edu$/.freeze
PATTERN_PHONE = /^\([0-9]{3}\)-[0-9]{3}-[0-9]{4}$/.freeze

def input_with_validation(prompt, pattern)
  input = nil
  until input =~ pattern
    puts prompt
    input = gets.chomp
  end
  input
end

def create_user(users)
  fname = input_with_validation 'Enter your first name:', PATTERN_NAME
  lname = input_with_validation 'Enter your last name:', PATTERN_NAME
  email = input_with_validation 'Enter your email address:', PATTERN_EMAIL
  phone = input_with_validation 'Enter your phone number:', PATTERN_PHONE
  user = People::UserHub.new(fname,lname,email,phone)
  5.times { |x| user.add_post("User post#{x+1}") }
  users << user
end

def delete_user(users)
  print 'Enter user email to delete: '
  email = gets.chomp
  index = users.find_index { |n| n.email == email }
  users.delete_at(index)
end

def update_user(users)
  print 'Enter user email to update:'
  email = gets.chomp
  index = users.find_index { |n| n.email == email }
  users[index].first_name = input_with_validation 'Enter your first name:', PATTERN_NAME
  users[index].last_name = input_with_validation 'Enter your last name:', PATTERN_NAME
  users[index].email = input_with_validation 'Enter your email address:', PATTERN_EMAIL
  users[index].phone = input_with_validation 'Enter your phone number:', PATTERN_PHONE
end

def print_all_users(users)
  puts "\nAll users:"
  users.each(&:to_s)
  puts
end

def print_users_with_posts(users)
  puts "\nUsers with posts:"
  users.each do |n|
    n.to_s
    n.posts.each(&:to_s)
    puts
  end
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
  when 1
    create_user(users)
  when 2
    delete_user(users)
  when 3
    update_user(users)
  when 4
    print_all_users(users)
  when 5
    print_users_with_posts(users)
  when 6
    exit
  else
    puts('Invalid choice')
  end
end
