class ApplicationController < ActionController::Base
    before_action :authenticate_user!
    protect_from_forgery with: :null_session
   
    private

    def authenticate_user!
        if request.format.json?
            authenticate_with_token
        else
         super
        end
    end

    def authenticate_with_token
          token = request.headers['Authorization']&.split(' ')&.last
        user = User.find_by(token: token)
    
        if user
            sign_in(user)
        else
             render json: { error: 'Token inválido' }, status: :unauthorized
        end
    end

    def current_user
        @current_user
    end
end
