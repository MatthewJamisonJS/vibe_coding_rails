# Vibe Coding Rails App Workflow

## Purpose
The Vibe Coding Rails app is designed to utilize Ollama to select the Deepseek-Coder-V2 model to analyze uploaded codebases(which auto-delete after 72 hours), and assist the User by assigning the AI the role of an Expert Ruby on Rails Architect with an emphasis on Hotwire development & taking prompts from the User about the Codebase with hopes of teaching & ensuring that the User has a working understanding about what is happening and why it's a better solution 
(e.g. 
1: Focus on the Fundamentals: They prioritize understanding core concepts over merely copying code.
2: Make It Work Before Making It Right: They emphasize getting the code functional before refining it.
3: Embrace Continuous Learning: They actively seek to expand their knowledge and skills.
//
4: Write Readable Code: They prioritize clarity and maintainability in their code.
5: Understand the Business Context: They recognize how their work impacts the business and its goals.
6: Communicate Effectively: They engage in clear and constructive communication with team members.
7: Practice Code Reviews: They value feedback and collaboration through regular code reviews.
8: Be Proactive in Problem-Solving: They take initiative to identify and address issues before they escalate.
9: Mentor Others: They share their knowledge and experience to help junior developers grow.
10: Balance Quality and Speed: They find a practical balance between delivering quickly and maintaining high-quality standards)

## Key Features
1. User authentication (Devise)
2. Runs Locally Ensuring Privacy
3. Real-time updates (Hotwire)
4. Adaptive styling for mobile and desktop
5. Uses Turbo Streaming
6. Coding Tasks, Software Development
7. Broad Language understanding
8. Uses Advanced reasoning capabilities

## Models and Relationships

1. **User**
  - Attributes: `id`, `email`, `role`, `encrypted_password`, `reset_password_token`, `reset_password_sent_at`, `remember_created_at`, `created_at`, `updated_at`
    - Relationships: `has_many :projects`, `has_many :chat_sessions`

2. **ChatSession**
  - Attributes: `id`, `user_id`, `project_id`, `content`, `created_at`, `updated_at`
    - Relationships: `belongs_to :user`, `belongs_to :project`

3. **Project**
  - Attributes: `id`, `user_id`, `name`, `created_at`, `updated_at`
    - Relationships: `belongs_to :user`, `has_one_attached :codebase`

## Plan of Action


**Ollama Integration:**

- Verify access to the Deepseek-Coder-V2 model.
- Set up the AppchatFunctionService and GetAiResponseJob in your app.
- Test the integration with a simple prompt.

**Codebase Uploads:**

- Implement file uploads using Active Storage.
- Optimize for speed and set up auto-deletion after 72 hours.
- Use Turbo Streams to improve real-time feedback during uploads.

**Turbo Streams for Chat Sessions:**

- Add real-time updates for chat messages using Turbo Streams.
- Ensure the chat interface is responsive and dynamic.

**Styling with Tailwind CSS:**

- Create a dynamic layout for mobile and desktop.
- Style the chat interface and file upload form.

**Rubocop Linting:**

- Set up Rubocop with a GitHub Actions workflow to enforce linting rules before deployment.

**TEST SMALL FILE FIRST** !!
