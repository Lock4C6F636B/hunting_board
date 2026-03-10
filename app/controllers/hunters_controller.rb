class HuntersController < CharacterController
  #Private---------------------------------------------
  private
  	def child_model
    	Hunter
  	end

   	def child_params
  		params.require(:hunter).permit(:name, :specialization, :rank, :skills, :origin, :description, :image_path)
	end
end
