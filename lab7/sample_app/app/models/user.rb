class User < ApplicationRecord
  before_save { self.email = email.downcase }

  has_secure_password

  validates :name, presence: true, length: { maximum: 50 }
  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i
  validates :email, presence: true, length: { maximum: 255 },
            format: { with: VALID_EMAIL_REGEX },
            uniqueness: { case_sensitive: false }

  validates :password, presence: true, length: { minimum: 6 }

  # Проверяет, совпадает ли введенный пароль с хешем в базе
  def authenticate(submitted_password)
    BCrypt::Password.new(password_digest) == submitted_password
  rescue BCrypt::Errors::InvalidHash
    false
  end
  def self.digest(string)
    cost = ActiveModel::SecurePassword.min_cost ? BCrypt::Engine::MIN_COST : BCrypt::Engine.cost
    BCrypt::Password.create(string, cost: cost)
  end
end