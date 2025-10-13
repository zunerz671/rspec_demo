class Product < ApplicationRecord
  validates :name, presence: true

  scope :available, -> { where(available: true) } # test in rails console
  scope :active, -> { where(available: false) }
end
