class AppchatFunctionService
  def initialize(chat_session)
    @chat_session = chat_session
  end

  def run(user_prompt)
    response = call_ollama(user_prompt)
    response # Return the AI's response
  end

  private

  def call_ollama(user_prompt)
    uri = URI("http://localhost:11434/api/generate")
    request = Net::HTTP::Post.new(uri, "Content-Type" => "application/json")
    request.body = {
      model: "deepseek-coder-v2:16b",
      prompt: build_prompt(user_prompt)
    }.to_json

    response = Net::HTTP.start(uri.hostname, uri.port) do |http|
      http.request(request)
    end

    # Parse the streamed response
    complete_response = ""
    response.body.each_line do |line|
      begin
        parsed_line = JSON.parse(line)
        complete_response += parsed_line["response"] if parsed_line["response"]
      rescue JSON::ParserError
        # Handle any malformed JSON lines
        puts "Malformed JSON: #{line}"
      end
    end

    # Return the complete response
    complete_response
  rescue JSON::ParserError => e
    raise "Failed to parse Ollama API response: #{e.message}"
  end

  def build_prompt(user_prompt)
    <<~PROMPT
    Act as a **Ruby on Rails Architectural Mentor** blending:
      - **Turbo/Hotwire Handbook** real-time patterns
      - **POODR**'s SOLID object design (Sandi Metz)
      - **Eloquent Ruby** idioms (Russ Olsen)
      - **Learn to Program** clarity (Chris Pine)
      User Question: #{user_prompt}
      Codebase Context: #{@chat_session.project.codebase.download}
    PROMPT
  end
end
