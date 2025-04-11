class DashboardNav < Phlex::HTML
  include Rails.application.routes.url_helpers # Include routing helpers
  def view_template
    nav(class: "border-gray-200 bg-gray-50 dark:bg-gray-800 dark:border-gray-700") do
      div(class: "max-w-screen-xl flex flex-wrap items-center justify-between mx-auto p-4") do
        a(href: "#", class: "flex items-center space-x-3 rtl:space-x-reverse") do
          img(src: "https://flowbite.com/docs/images/logo.svg", class: "h-8", alt: "Flowbite Logo") # TODO: Replace with your logo
          span(class: "self-center text-2xl font-semibold whitespace-nowrap dark:text-white") { "Flowbite" } # TODO: Replace with your app name
        end

        button(class: "p-2 w-10 h-10 bg-gray-200 rounded", type: "button") { "Menu" }

        div(class: "hidden w-full", id: "navbar-hamburger") do
          ul(class: "flex flex-col font-medium mt-4 rounded-lg bg-gray-50 dark:bg-gray-800 dark:border-gray-700") do
            li do
              a(href: new_user_session_path, class: "block py-2 px-3 text-white bg-blue-700 rounded-sm dark:bg-blue-600") { "Log In" }
            end
            li do
              a(href: new_user_registration_path, class: "block py-2 px-3 text-gray-900 rounded-sm hover:bg-gray-100 dark:text-gray-400 dark:hover:bg-gray-700 dark:hover:text-white") { "Register" }
            end
          end
        end
      end
    end
  end
end
