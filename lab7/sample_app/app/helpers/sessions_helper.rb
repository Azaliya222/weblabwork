module SessionsHelper
  # Записывает id пользователя в сессию (вход)
  def log_in(user)
    session[:user_id] = user.id
  end
end
