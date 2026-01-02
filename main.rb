require_relative 'game_board'

class Game_control
  @@guess_count = 1
  @@MAX_TURNS = 12
  def self.startGame
    @round = Gambe_board.new
    self.play_game()
  end

  def self.get_player_guess()
    # puts "Secret Code: #{@round.secret_code}"
    @round.user_guess.map!.with_index do |item, index|
      puts "Enter your guess #{index + 1}. : red - green - blue - yellow - white - pink"
      item = gets.chomp
    end
    puts "#{@round.user_guess}"
  end

  def self.play_game()
    puts "-----------------------"
    puts "Turn #{@@guess_count}:"
    self.get_player_guess()
    until @round.check_guess? do
      @@guess_count += 1
      puts "-----------------------"
      puts "Turn #{@@guess_count}:"
      self.get_player_guess()
      
      if @@guess_count > @@MAX_TURNS  
        puts "Ups, took to many tries! Game Over."
        break;
      end

    end

  end

end


Game_control.startGame()