# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    # Si el usuario no está autenticado, solo puede leer artículos
    user ||= User.new # Usuario invitado (guest user)

    # Todos pueden leer artículos
    can :read, Article

    # Usuario autenticado
    if user.persisted?
      # Rol: User (0) - Puede gestionar sus propios artículos
      if user.user?
        can :create, Article
        can [:update, :destroy], Article, user_id: user.id
      end

      # Rol: Moderator (1) - Puede editar todos los artículos
      if user.moderator?
        can :create, Article
        can :update, Article
        can :destroy, Article, user_id: user.id # Solo puede eliminar los suyos
      end

      # Rol: Admin (2) - Control total sobre todos los artículos
      if user.admin?
        can :manage, Article # :manage permite todas las acciones
      end
    end

    # Ver https://github.com/CanCanCommunity/cancancan/blob/develop/docs/define_check_abilities.md
    # para más detalles sobre cómo definir habilidades.
  end
end
