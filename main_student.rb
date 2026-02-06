require_relative './student'

hub = Student.new('bing', 'bong', 'bing@bong.com', '1234567890', '11111', 'cse')

hub.add_post('test1')
hub.add_post('helpme')
hub.add_post('heehee')
hub.add_post('wowzers')

hub.to_s

hub.posts[0].to_s
hub.posts[1].to_s
hub.posts[2].to_s
hub.posts[3].to_s
