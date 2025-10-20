class RegisterController < ApplicationController
    allow_unauthenticated_access

    def new
        @user = User.new
    end

    def create
        @user = User.new(new_user_params)
        if @user.save
            redirect_to new_session_path, notice: "Registration successful!"
        else
            render :new, status: :unprocessable_entity
        end
    end

    private

    def new_user_params
        params.require(:user).permit(:email_address, :password)
    end
end
