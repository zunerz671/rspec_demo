class Product < ApplicationRecord
  validates :name, presence: true

  scope :cancelled, -> { where(cancelled: true) } # test in rails console
  scope :active, -> { where(cancelled: false) }
end
