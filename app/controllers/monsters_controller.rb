class MonstersController < CharacterController
  private
	def child_model
    	Monster
  	end

  	def child_params
  	  params.require(:monster).permit(:name, :race, :rank, :skills, :origin, :description, :image_path)
  	end
end
