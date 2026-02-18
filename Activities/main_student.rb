require_relative './people/er_hub'
require_relative 'people/student'
require_relative './st'

hub = People::Student.new('FirstName', 'LastName', 'test@email.com', '1234567890', '11111', 'cse')

hub.add_post('test1')
hub.add_post('test2')
hub.add_post('test3')
hub.add_post('test4')
hub.add_post('test5')

hub.to_s
hub.posts.each(&:to_s)
