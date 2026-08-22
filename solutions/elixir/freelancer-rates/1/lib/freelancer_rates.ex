defmodule FreelancerRates do
  def daily_rate(hourly_rate) do
    hourly_rate * 8.0
  end

  def apply_discount(before_discount, discount) do
    before_discount * (1 - discount / 100)
  end

  def monthly_rate(hourly_rate, discount) do
    raw_monthly = daily_rate(hourly_rate) * 22
    discounted_monthly = apply_discount(raw_monthly, discount)
    ceil(discounted_monthly)
  end

  def days_in_budget(budget, hourly_rate, discount) do
    discounted_daily = apply_discount(daily_rate(hourly_rate), discount)
    Float.floor(budget / discounted_daily, 1)
  end
end

