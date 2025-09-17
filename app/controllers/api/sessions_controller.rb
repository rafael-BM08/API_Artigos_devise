class Api::SessionsController < ApplicationController
  skip_before_action :authenticate_user!
  
    def create
        user = User.find_by(email: params[:email])
    
        if user&.valid_password?(params[:password])
            render json: { 
                message: 'Login realizado com sucesso',
                token: user.token,
                user: { id: user.id, email: user.email }
            }
        else
            render json: { error: 'Email ou senha inválidos' }, status: :unauthorized
        end
    end


    def register
        user = User.new(user_params)

        if user.save
            render json: {
                message: 'Usuário criado com sucesso',
                token: user.token,
                user: { id: user.id, email: user.email }
            }, status: :created
        else
            render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
    end

    private

    def user_params
        params.require(:user).permit(:email, :password, :password_confirmation)
    end

end