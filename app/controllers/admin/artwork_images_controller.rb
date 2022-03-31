module Admin
  class ArtworkImagesController < Admin::BaseController

    before_action :set_artwork_image, only: %i[ edit update destroy deactivate reactivate ]
    before_action :set_artwork, only: %i[ index new create edit update deactivate reactivate ]

    def index
      @artwork_images = ArtworkImage.where(artwork_id: @artwork.id)
    end

    def show; end

    def new
      @artwork_image = ArtworkImage.new
    end

    def edit; end

    def create
      @artwork_image = ArtworkImage.new(artwork_image_params)
      if @artwork_image.save
        respond_to do |format|
          format.html do
            flash[:notice] = 'Artwork image created.'
            redirect_to admin_artwork_artwork_images_url(@artwork)
          end
          format.json { render :show, status: :created, location: @artwork_image }
        end
      else
        respond_to do |format|
          format.html do
            render :new, status: :unprocessable_entity
          end
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    def update
      if @artwork_image.update(artwork_image_params)
        respond_to do |format|
          format.html do
            flash[:notice] = 'Artwork image updated.'
            redirect_to admin_artwork_artwork_images_url(@artwork)
          end
          format.json { render :show, status: :ok, location: @artwork_image }
        end
      else
        respond_to do |format|
          format.html do
            render :edit, status: :unprocessable_entity
          end
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    def destroy
      @artwork_image.destroy
      respond_to do |format|
        format.html do
          flash[:notice] = 'Artwork image destroyed.'
          redirect_to admin_artwork_artwork_images_url(@artwork)
        end
        format.json { head :no_content }
      end
    end

    def deactivate
      @artwork_image.discard
      flash[:notice] = 'Artwork image deactivated.'
      redirect_to admin_artwork_artwork_images_url(@artwork)
    end

    def reactivate
      @artwork_image.undiscard
      flash[:notice] = 'Artwork image reactivated.'
      redirect_to admin_artwork_artwork_images_url(@artwork)
    end

    private

    def set_artwork_image
      @artwork_image = ArtworkImage.find(params[:id])
    end

    def set_artwork
      @artwork = Artwork.friendly.find(params[:artwork_id])
    end

    def artwork_image_params
      params.require(:artwork_image).permit(:artwork_id, :image_file)
    end

  end
end
