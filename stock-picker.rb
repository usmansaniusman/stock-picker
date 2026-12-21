def stock_picker(prices)
  return [] if prices.length < 2

  min_price = prices[0]
  min_day = 0
  best_profit = -Float::INFINITY
  best_days = [0, 1]

  prices.each_with_index do |price, day|
    next if day.zero?

    profit = price - min_price
    if profit > best_profit
      best_profit = profit
      best_days = [min_day, day]
    end

    if price < min_price
      min_price = price
      min_day = day
    end
  end

  best_days
end