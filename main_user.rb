require_relative './people/user_hub'
require_relative './post'

class MainUser

  fname = nil
  lname = nil
  email = nil
  phone = nil

  fname_pattern = /^[A-Z][A-Za-z]{3,}$/
  lname_pattern = /^[A-Z][a-z]{3,}$/
  email_pattern = /^[A-Za-z]{1,}.[0-9]{1,}@osu.edu$/
  phone_pattern = /^\([0-9]{3}\)-[0-9]{3}-[0-9]{4}$/


  while fname_pattern.match?(fname) != true
    puts('Enter first name')
    fname = gets.chomp
  end
  while lname_pattern.match?(lname) != true
    puts('Enter last name')
    lname = gets.chomp
  end
  while email_pattern.match?(email) != true
    puts('Enter email')
    email = gets.chomp
  end
  while phone_pattern.match?(phone) != true
    puts('Enter phone number')
    phone = gets.chomp
  end

  hub = People::UserHub.new(fname, lname, email, phone)

  hub.add_post('test1')
  hub.add_post('test2')
  hub.add_post('test3')
  hub.add_post('test4')
  hub.add_post('test5')

  hub.to_s
  hub.posts.each(&:to_s)
end
  