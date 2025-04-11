class HomeIndex < Phlex::HTML
  def view_template
    # Render the reusable dashboard navigation
    div(class: "text-center mt-10") do
      h1(class: "text-4xl font-bold text-gray-800") { "Welcome to VibeCodingRails" }
      p(class: "text-lg text-gray-600 mt-4") { "Your personalized coding assistant." }

      div(class: "mt-8 space-y-4") do
        h2(class: "text-2xl font-semibold text-gray-700") { "How to Use This App" }
        ol(class: "list-decimal list-inside text-left mx-auto max-w-md text-gray-700") do
          li { "Sign up or log in to your account." }
          li { "Upload your codebase (it will auto-delete after 72 hours)." }
          li { "Start a new chat to ask questions about your code." }
          li { "Receive AI-powered guidance and learn best practices." }
          li { "Revisit your chat history anytime (codebases are not stored)." }
        end
      end
    end
  end
end
