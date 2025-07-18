require 'win32ole'

class TextToSpeechService
  def self.speak(text)
    begin
      sapi = WIN32OLE.new('SAPI.SpVoice')  # Windows SAPI Engine  
      sapi.Speak(text)  # टेक्स्ट बोलने के लिए  
      true
    rescue => e
      puts "Error: #{e.message}"
      false
    end
  end
end
