class SpeechController < ApplicationController
	  skip_forgery_protection 
  def text_to_speech
  	Rails.logger.debug"shyammmm #{params[:text]}"
    text = params[:text]

    if text.present?
      TextToSpeechService.speak(text)  
      render json: { message: "Speaking: #{text}" }
    else
      render json: { error: "No text provided!" }, status: 400
    end
  end
end
