class SearchParameter < ApplicationRecord
  # Validations - these ensure data integrity before saving to database
  validates :origin, presence: true
  validates :destination, presence: true
  validates :departure_date, presence: true
  validates :passengers, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :cabin_class, presence: true, inclusion: { in: %w[economy premium_economy business first] }

  # Custom validation - departure_date must be in the future
  validate :departure_date_must_be_in_future

  # Custom validation - return_date must be after departure_date (if provided)
  validate :return_date_must_be_after_departure_date, if: :return_date?

  # Callback - normalize data before validation
  before_validation :normalize_airport_codes

  private

  def departure_date_must_be_in_future
    # The 'errors.add' method adds an error message to a specific field
    # 'self' refers to the current SearchParameter instance
    if departure_date.present? && departure_date < Date.today
      errors.add(:departure_date, "must be today or in the future")
    end
  end

  def return_date_must_be_after_departure_date
    if return_date.present? && departure_date.present? && return_date <= departure_date
      errors.add(:return_date, "must be after departure date")
    end
  end

  def normalize_airport_codes
    # The '&' is the "safe navigation operator" - it only calls upcase if origin is not nil
    # This prevents "undefined method 'upcase' for nil" errors
    self.origin = origin&.upcase&.strip
    self.destination = destination&.upcase&.strip
  end
end
