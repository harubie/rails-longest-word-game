require 'httparty'

class GamesController < ApplicationController
  def new
    @letters = ('A'..'Z').to_a.sample(10)
  end

  def score
    # 1. get the letters from answer
    # 2. split answer into array
    # 3. compare answer array with letter array
    # 4. if all letter in answer array includes letters in letter array
    # 5. check api if word is valid
    # 6. else return "sorry (word) cant be built from letter array"

    @letters = params[:letters].split(',').map { |l| l.strip.upcase }
    @answer = params[:answer].upcase.chars
    # create duplicate array to manipulate
    available_letters = @letters.dup

    @answer.each do |letter|
      if available_letters.include?(letter)
        available_letters.delete_at(available_letters.index(letter))
      else
        @result = "Sorry! #{@answer.join} can't be built from letters."
        return render :score
      end
    end

    # adding response
    response = HTTParty.get("https://dictionary.lewagon.com/#{params[:answer]}")
    puts "Response: #{response.parsed_response}"

    if response.success? && response.parsed_response['found']
      @result = "Congratulations! #{params[:answer]} is a valid English word!"
    else
      @result = "Sorry but #{params[:answer]} does not seem to be a valid English word.."
    end
  end
end
