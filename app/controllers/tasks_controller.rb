class TasksController < ApplicationController
  def index
    tasks = Task.includes(:user)
    render json: tasks.as_json(include: :user)
  end

  def show
    task = Task.find(params[:id])
    render json: task.as_json(include: :user)
  end

  def create
    task = Task.new(task_params)

if task.save
  render json: task, status: :created
else
  render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
end
  end

  def update
    task = Task.find(params[:id])
    task.update(task_params)
    render json: task
  end

  def destroy
    task = Task.find(params[:id])
    task.destroy
    render json: { message: "Task deleted successfully" }
  end

  private

  def task_params
    params.require(:task).permit(:title, :description, :status, :user_id)
  end
end