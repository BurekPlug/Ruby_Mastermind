class Gambe_board
  attr_accessor :secret_code, :user_guess
  def initialize()
    # @secret_code = ['red', 'blue', 'green', 'yellow']
    @secret_code = randomize_secret_code
    @user_guess = Array.new(4, " ")
  end

  def randomize_secret_code
    rand_sec_code = Array.new(4, " ")
    rand_sec_code.map! do |clr|
      clr = case Random.new.rand(6)
      when 0 then "red"
      when 1 then "green"
      when 2 then "blue"
      when 3 then "yellow"
      when 4 then "white"
      else "pink"
      end
    end
    puts "Secret code: #{rand_sec_code}"
    rand_sec_code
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