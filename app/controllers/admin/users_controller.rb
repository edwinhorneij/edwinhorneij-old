module Admin
  class UsersController < Admin::BaseController

    before_action :set_user, only: %i[edit update destroy deactivate reactivate]

    def index
      @users = User.all
    end

    def new
      @user = User.new
    end

    def edit; end

    def create
      @user = User.new(user_params)

      respond_to do |format|
        if @user.save
          format.html do
            flash[:notice] = 'User created.'
            redirect_to admin_user_path @user
          end
          format.json { render :edit, status: :created, location: @user }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end

    def update
      respond_to do |format|
        if @user.update(user_params)
          format.html do
            flash[:notice] = 'User updated.'
            redirect_to admin_user_path @user
          end
          format.json { render :edit, status: :ok, location: @user }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @user.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /users/1 or /users/1.json
    def destroy
      @user.destroy
      respond_to do |format|
        format.html do
          flash[:notice] = 'User destroyed.'
          redirect_to admin_users_path @user
        end
        format.json { head :no_content }
      end
    end

    def deactivate
      @user.discard
      flash[:notice] = 'User deactivated.'
      redirect_to admin_users_path
    end

    def reactivate
      @user.undiscard
      flash[:notice] = 'User reactivated.'
      redirect_to admin_users_path
    end

    private

    def set_user
      @user = User.friendly.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation, :administrator)
    end
  end

end
