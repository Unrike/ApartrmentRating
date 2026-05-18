class ImagesController < ApplicationController
  before_action :authenticate_user!

  def index
    @images = Image.all
  end

  def show
    @image = Image.find(params[:id])
    @current_vote = @image.votes.find_by(user: current_user)
  end

  def view
    @image = Image.find(params[:id])
    @current_vote = @image.votes.find_by(user: current_user)
  end

  def browse
    @image = Image.order(id: :asc).first

    # Если передан параметр after_id, ищем картинку, которая идет ПОСЛЕ неё
    if params[:after_id]
      @image = Image.where("id > ?", params[:after_id]).order(id: :asc).first
    end
    @current_vote = @image&.votes&.find_by(user: current_user) if @image
    @end_of_stream = @image.nil?
  end
end
