=begin
this is template class for hunters and monsters
i purposely designed hunter and monster to be as similiar as possible.
only difference is Hunter has "profession" and monster has "race"

It is minor difference, but for models/tables i would need to make additional tables
or i could ignore similiarity and make two normal tables. One for hunters one for monsters

...So only controller has template class, models do not
=end

class CharacterController < ApplicationController
  before_action :set_character, only: %i[show edit update destroy]
  #call set character before show, edit, update, destroy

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
    if @character.portrait.attached? #get old one before replacing with new one
      old_blob = @character.portrait.blob 
    end
  
    if @character.update(child_params) #update model
      if old_blob && @character.portrait.blob != old_blob #if portrait is new, delete the old blob
        old_blob.purge
      end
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

   	def child_params #parameters of what from http input form can get to model
  		raise NotImplementedError #children have different parameter, need to implement themselves
	  end

   	def child_model
    	raise NotImplementedError
  	end
end
