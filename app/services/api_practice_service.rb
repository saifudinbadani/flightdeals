class ApiPracticeService
  include HTTParty
  base_uri "https://jsonplaceholder.typicode.com"

  def initialize(user_id)
    @user_id = user_id
  end

  def call
    response = fetch_posts
    parse_response(response)
  end

  private

  def fetch_posts
    # Makes GET request to: https://jsonplaceholder.typicode.com/posts?userId=1
    self.class.get("/posts", query: { userId: @user_id })
  end

  def parse_response(response)
    if response.success?
      posts = response.parsed_response
      {
        success: true,
        count: posts.size,
        posts: posts.map { |p| { id: p["id"], title: p["title"] } }
      }
    else
      { success: false, error: "API returned #{response.code}" }
    end
  end
end
