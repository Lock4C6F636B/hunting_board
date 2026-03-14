class CharacterController < ApplicationController
  before_action :set_character, only: %i[show edit update destroy]
  #call set product before show, edit, update, destroy

  #Read-----------------------------------------------
  def index
    @characters = child_model.all
  end

  def show
  end

  #Create---------------------------------------------
  #if not using render or redirect, it will look for html of same name
  def new #implicitely call new.html
    @character = child_model.new
  end

   def create
    @character = child_model.new(child_params)
    if @character.save
      redirect_to @character
    else
      render :new, status: :unprocessable_entity
    end
  end

  #Update---------------------------------------------
  def edit #retrive item and render edit.html
  end

  def update
    #if picture is present, make sure it is picture
    if child_params[:portrait].present? && @character.portrait.attached
      @character.portrait.purge
    end
    
    if @character.update(child_params)
      redirect_to @character
    else
      render :edit, status: :unprocessable_entity
    end
  end

  #Destroy---------------------------------------------
  def destroy
    @character.destroy
  	redirect_to send("#{child_model.model_name.route_key}_path")
  end


  #Private---------------------------------------------
  private
   	def set_character #retrive entry from database
     	@character = child_model.find(params[:id])
   	end

   	def child_params
  		raise NotImplementedError
	end

   	def child_model
    	raise NotImplementedError
  	end
end
