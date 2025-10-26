class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # --- Associações ---
  has_many :movies, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :import_batches

  # --- Validações ---
  validates :name, presence: true, length: { maximum: 100 }
  validates :email, presence: true, uniqueness: true
  validates :password, confirmation: true, allow_blank: true

  # --- Métodos ---
  def update_with_password(params)
    current_password = params.delete(:current_password)

    if params[:password].blank? && params[:email] == email
      update(params.except(:current_password))
      return true
    end

    if valid_password?(current_password)
      if params[:password].blank?
        params.delete(:password)
        params.delete(:password_confirmation)
      end
      update(params.except(:current_password))
    else
      errors.add(:current_password, current_password.blank? ? :blank : :invalid)
      false
    end
  end

  def display_name
    name.presence || email.split("@").first
  end
end
