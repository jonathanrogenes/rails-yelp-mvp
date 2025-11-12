class RestaurantsController < ApplicationController

  def index
    @restaurants = Restaurant.all
    @restaurant = @restaurants.each do |restaurant|
      restaurant.name
    end

  end

  def show
    @restaurant = Restaurant.find(params[:id])
  end

  def new
    @restaurant = Restaurant.new
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)
    if @restaurant.save
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: '404'
    end
  end


  private

  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :rating, :category)
  end

end
