class Api::V1::RatingsController < ApplicationController
  def create
    ActiveRecord::Base.transaction do
      create_store
      create_rating
    end

    render json: @rating, status: :created
  rescue ActiveRecord::RecordInvalid => e
    render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  private
  def create_rating
    @rating = Rating.new(rating_params)

    @rating.store_id = @store.id
    @rating.save!
  end

  def create_store
    @store = Store.find_or_create_by!(
      longlat: "POINT(#{params[:store][:longitude]} #{params[:store][:latitude]})",
      name: params[:store][:name],
      address: params[:store][:address],
      google_place_id: params[:store][:google_place_id]
    )
  end

  def rating_params
    params.require(:rating).permit(:value, :opinion, :user_name)
  end
end
