class VotesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_image

  def create
    @vote = Vote.find_or_initialize_by(user: current_user, image: @image)
    @vote.value = vote_params[:value]

    if @vote.save
      if request.referer&.include?("/browse")
        redirect_to browse_path(after_id: @image.id), notice: "Оценка сохранена!"
      else
        redirect_back fallback_location: images_path, notice: "Оценка сохранена!"
      end
    else
      redirect_back fallback_location: images_path, alert: @vote.errors.full_messages.to_sentence
    end
  end

  private

  def set_image
    @image = Image.find(params[:image_id])
  end

  def vote_params
    params.require(:vote).permit(:value)
  end
end
