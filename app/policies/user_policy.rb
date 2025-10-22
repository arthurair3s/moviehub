class UserPolicy < ApplicationPolicy
  def update?
    user.present? && user == record
  end

  def edit?
    update?
  end

  def show?
    true # perfil público, se quiser
  end

  def destroy?
    user.present? && user.admin? # se tiver admins
  end
end
