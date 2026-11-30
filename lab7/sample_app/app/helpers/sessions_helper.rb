module SessionsHelper
  # Записывает id пользователя в сессию (вход)
  def log_in(user)
    session[:user_id] = user.id
  end

  # Возвращает текущего вошедшего пользователя (если он есть)
  def current_user
    if session[:user_id]
      @current_user ||= User.find_by(id: session[:user_id])
    end
  end

  # Возвращает true, если пользователь вошел в систему
  def logged_in?
    !current_user.nil?
  end
  # Удаляет сессию (выход)
  def log_out
    session.delete(:user_id)
    @current_user = nil
  end
end