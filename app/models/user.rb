class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :movies, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :import_batches

  validates :name, presence: true, length: { maximum: 100 }
  validates :email, presence: true, uniqueness: true
  validates :password, confirmation: true, allow_blank: true

  def update_with_password(params)
    current_password = params.delete(:current_password)

    # Permite atualizar dados sem senha, caso a senha não esteja sendo alterada
    if params[:password].blank? && params[:email] == email
      update(params.except(:current_password))
      return true
    end

    # Exige senha atual apenas quando há tentativa de alterar senha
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
    # Usa o nome cadastrado ou, se ausente, parte inicial do e-mail
    name.presence || email.split("@").first
  end
end
