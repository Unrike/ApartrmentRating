class LanguagesController < ApplicationController
  def change
    # Сохраняем выбор в сессии
    session[:locale] = params[:locale] if params[:locale].present?

    # Возвращаемся туда, откуда пришли
    redirect_back(fallback_location: root_path)
  end
end
