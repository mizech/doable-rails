require "debug"

class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(set_params)

    if @project.save
      redirect_to projects_path
      flash.now[:messages] = "Project has become created."
    else
      flash.now[:messages] = @project.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])

    if @project.update(set_params)
      redirect_to project_path(@project)
      flash.now[:messages] = "Project has become updated."
    else
      flash.now[:messages] = @project.errors.full_messages
      render :edit, status: unprocessable_entity
    end
  end

  def destroy
    @project = Project.find(params[:id])
    @project.destroy

    redirect_to projects_path
  end

  def set_params
    params.require(:project).permit(:name)
  end
end
