class ProjectsController < ApplicationController
  before_action :authenticate_user!

  def new
    @project = Project.new
  end

  def create
    @project = current_user.projects.new(project_params)

    if @project.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to chat_sessions_path, notice: "Codebase uploaded successfully." }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def project_params
    params.require(:project).permit(:name, :codebase)
  end
end
