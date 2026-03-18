class Deal < ApplicationRecord
  # Association - a deal belongs to an airline
  belongs_to :airline, optional: true

  # Presence validations - these fields are required
  validates :origin, presence: true
  validates :destination, presence: true
  validates :price, presence: true
  validates :departure_date, presence: true

  # Numericality - price must be a positive number
  validates :price, numericality: { greater_than: 0, less_than_or_equal_to: 50000 }

  # Custom validation - departure date must be in the future
  validate :departure_date_must_be_in_future

  validate :origin_and_destination_must_differ

  # Scopes - reusable query methods
  scope :cheap, -> { where("price < ?", 300) }
  scope :expensive, -> { where("price > ?", 500) }
  scope :from_city, ->(city) { where(origin: city) }
  scope :departing_soon, -> { where("departure_date < ?", 1.week.from_now) }
  scope :cheapest_first, -> { order(price: :asc) }

  # Callbacks
  before_create :generate_deal_code
  after_update :log_price_change, if: :saved_change_to_price?

  private

  def departure_date_must_be_in_future
    return if departure_date.blank?

    if departure_date < Date.today
      errors.add(:departure_date, "must be in the future")
    end
  end

  def origin_and_destination_must_differ
    return if origin.blank? or destination.blank?

    if origin == destination
      errors.add(:origin, "origin and destination should be different")
    end
  end

  def generate_deal_code
    return if origin.blank? or destination.blank? or departure_date.blank?

    self.code = "#{origin}-#{destination}-#{departure_date.strftime('%Y%m%d')}"
  end

  def log_price_change
    old_price = saved_change_to_price[0]
    new_price = saved_change_to_price[1]
    Rails.logger.info("Deal price updated from $#{old_price} to $#{new_price}")
  end
end
