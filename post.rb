require 'date'

class Post
  @@id_count = 1

  def initialize(content)
    @post_id = @@id_count
    @@id_count += 1
    @date = DateTime.now.to_s
    @content = content
  end

  def to_s
    final = "Post #{@post_id}, Date: #{@date}, #{@content}"
    puts final
  end
end
