class MonstersController < CharacterController
  private
		def child_model
    	Monster
  	end

  	def child_params
		  params.require(:monster).permit(:name, :race, :rank, :skills, :origin, :description, :portrait).tap do |p|
		    %i[name skills origin description].each { |f| p[f] = nil if p[f].blank? }
		  end
		end
end
