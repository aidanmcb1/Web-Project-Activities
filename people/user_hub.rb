module People
  class UserHub

    attr_accessor :first_name, :last_name, :email, :phone, :posts

    def initialize(first_name, last_name, email, phone)
      @first_name = first_name
      @last_name = last_name
      @email = email
      @phone = phone
      @posts = []
    end

    def add_post(content)
      new = Post.new(content)
      @posts.push(new)
    end

    def to_s
      puts("UserHub: #{@first_name} #{@last_name}, Email: #{@email}, Phone: #{@phone}, Number of posts: #{@posts.length.to_s}")
    end
  end
end
