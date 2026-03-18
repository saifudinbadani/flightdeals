class Airline < ApplicationRecord
  has_many :deals

  validates :name, presence: true
  validates :code, presence: true, length: { is: 2 }, format: { with: /\A[A-Z]+\z/, message: "must be uppercase letters only" }

  before_validation :normalize_airline_code

  private

  def normalize_airline_code
    # The '&' is the "safe navigation operator" - it only calls upcase if code is not nil
    # This prevents "undefined method 'upcase' for nil" errors
    self.code = code&.upcase&.strip
  end
end
