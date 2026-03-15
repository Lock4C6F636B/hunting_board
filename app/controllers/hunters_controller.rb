class HuntersController < CharacterController
  #Private---------------------------------------------
  private
  	def child_model
    	Hunter
  	end

   	def child_params
      params.require(:hunter).permit(:name, :profession, :rank, :skills, :origin, :description, :portrait).tap do |p|
        %i[skills origin description].each { |f| p[f] = nil if p[f].blank? }
      end
    end
end
