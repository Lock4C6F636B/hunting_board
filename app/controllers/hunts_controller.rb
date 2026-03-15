class HuntsController < ApplicationController
  before_action :set_hunt, only: %i[ show edit update destroy ] 
  #call set product before show, edit, update, destroy

  def index
    if params[:hunter_id] #if we are coming from hunters_show
      @hunts = Hunt.where(hunters_id: params[:hunter_id]).includes(:hunter, :monster)
    elsif params[:monster_id] #if we are coming from monsters_show
      @hunts = Hunt.where(monsters_id: params[:monster_id]).includes(:hunter, :monster)
    else
      @hunts = Hunt.all.includes(:hunter, :monster)
    end
  end

  def show
  end

  #New---------------------------------------------
  #if not using render or redirect, it will look for html of same name
  def new #implicitely call new.html
    @hunt = Hunt.new # creates temporary object just to give the form something to bind to... not saved to database
    @hunters = Hunter.all.order(:name) #retrive all hunters for dropdown
  	@monsters = Monster.all.order(:name)
  end

  def create
    @hunt = Hunt.new(hunt_params)
    if @hunt.save
      redirect_to @hunt
    else
      @hunters = Hunter.all.order(:name)
      @monsters = Monster.all.order(:name)
      render :new, status: :unprocessable_entity
    end
  end


  #Update---------------------------------------------
  def edit #retrive item and render edit.html
  	@hunters = Hunter.all.order(:name) #retrive all hunters for dropdown
  	@monsters = Monster.all.order(:name)
  end

  def update
  	if @hunt.update(hunt_params)
      redirect_to @hunt
    else
      @hunters = Hunter.all.order(:name)
      @monsters = Monster.all.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end


  #Destroy---------------------------------------------
  def destroy
    @hunt.destroy
    redirect_to hunts_path #return to main menu/index
  end


  #Private---------------------------------------------
  private
    def set_hunt #retrive entry from database
      @hunt = Hunt.find(params[:id])
    end

    def hunt_params
      params.require(:hunt).permit(:hunters_id, :monsters_id, :location, :start_date, :end_date, :status, :notes)
    end
end
