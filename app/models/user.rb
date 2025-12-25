class User < ApplicationRecord
  has_secure_password
  enum role: { viewer: 0, admin: 1 }
  validates :email, uniqueness: true
end
