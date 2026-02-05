require 'date'

class Post
  @@id_count = 1

  def initialize(content)
    @post_id = @@id_count
    @@id_count += 1
    @date = DateTime.now
    @content = content
  end

  def to_s
    puts("Post " + @post_id + ", Date: " + @date + ", " + @content)
  end
end
