class Chat < Phlex::HTML
  def view_template
    div(class: "chat-container") do
      turbo_frame_tag "chat" do # Turbo Frame for dynamic updates
        form_with url: chat_sessions_path, method: :post, local: false do |f|
          f.text_area :content, placeholder: "Ask your question...", class: "w-full p-2 border"
          f.submit "Send", class: "btn bg-blue-500 text-white px-4 py-2"
        end
      end
    end
  end
end
