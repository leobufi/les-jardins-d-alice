class SiteSetting < ApplicationRecord
  has_one_attached :background

  def self.current
    first || create!
  end
end
