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

  # Запоминает пользователя в постоянных куках
  def remember(user)
    user.remember
    cookies.permanent.signed[:user_id] = user.id
    cookies.permanent[:remember_token] = user.remember_token
  end

  # Возвращает текущего пользователя (с учетом куки)
  def current_user
    if (user_id = session[:user_id])
      @current_user ||= User.find_by(id: user_id)
    elsif (user_id = cookies.signed[:user_id])
      user = User.find_by(id: user_id)
      if user && user.authenticated?(cookies[:remember_token])
        log_in user
        @current_user = user
      end
    end
  end

  # Забывает пользователя (удаляет куки)
  def forget(user)
    user.update_attribute(:remember_digest, nil)
    cookies.delete(:user_id)
    cookies.delete(:remember_token)
  end

  # Выход из системы
  def log_out
    forget(current_user) if current_user
    session.delete(:user_id)
    @current_user = nil
  end
end