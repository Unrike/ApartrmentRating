module Api
  class VotesController < ApplicationController
    before_action :authenticate_user!
    before_action :set_image

    def create
      @vote = Vote.find_or_initialize_by(user: current_user, image: @image)
      @vote.value = vote_params[:value]

      if @vote.save
        render json: {
          success: true,
          vote: @vote.value,
          average_rating: @image.average_rating,
          votes_count: @image.votes.count,
          message: "Оценка сохранена!"
        }, status: :ok
      else
        render json: {
          success: false,
          errors: @vote.errors.full_messages
        }, status: :unprocessable_entity
      end
    end

    def update
      create # Используем ту же логику
    end

    private

    def set_image
      @image = Image.find(params[:image_id])
    end

    def vote_params
      params.require(:vote).permit(:value)
    end
  end
end
