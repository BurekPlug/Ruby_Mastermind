class Gambe_board
  attr_accessor :secret_code, :user_guess
  def initialize()
    @secret_code = ['red', 'blue', 'green', 'yellow']
    @user_guess = Array.new(4, " ")
  end

  def check_guess?
    direct_hits = 0
    wrong_whole = 0
    @user_guess.each.with_index do |itm,idx|
      if itm == @secret_code[idx]
        direct_hits += 1
      elsif @secret_code.include?(itm)
        wrong_whole += 1
      end
    end

    if direct_hits == 4
      puts "You guessed the secret code!"
      true
    else
      puts "You have to #{direct_hits} direct matches!"
      puts "You have the right color but wrong postion #{wrong_whole} times!"
      false
    end

  end

end