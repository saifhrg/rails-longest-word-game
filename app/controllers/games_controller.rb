  require "json"
  require "open-uri"

class GamesController < ApplicationController

  def new
    @letters = ("a".."z").to_a.sample(10);

  end

  def score
    @word = params[:score]
    letters = params[:letters].split("")
    url = "https://dictionary.lewagon.com/#{@word}"
    user_serialized = URI.parse(url).read
    user = JSON.parse(user_serialized);
    @result = ""
    word_splitted = @word.split("");

    word_splitted.each do |letter|
      if letters.include?(letter)
        letters.delete_at(letters.index(letter))
        if user["found"] == true
            @result = "Congrats #{@word} is a valid English word !"
        elsif user["found"] == false
            @result = "not in dictionnary"
          end
      else
        @result = "Sorry but #{@word} can't be built out of #{letters}"
      end
    end
    
end

end
