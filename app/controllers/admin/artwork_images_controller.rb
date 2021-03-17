module Admin
  class ArtworkImagesController < ApplicationController

    before_action :set_artwork_image, only: %i[edit update destroy]
    before_action :set_artwork, only: %i[index new create edit update]

    def index
      @artwork_images = ArtworkImage.where(artwork_id: params[:artwork_id])
    end

    # GET /admin/artwork_images/1 or /admin/artwork_images/1.json
    def show
    end

    # GET /admin/artwork_images/new
    def new
      @artwork_image = ArtworkImage.new
    end

    # GET /admin/artwork_images/1/edit
    def edit
    end

    # POST /admin/artwork_images or /admin/artwork_images.json
    def create
      @artwork_image = ArtworkImage.new(artwork_image_params)

      respond_to do |format|
        if @artwork_image.save
          format.html { redirect_to admin_artwork_artwork_images_url, notice: "Artwork image was successfully created." }
          format.json { render :show, status: :created, location: @artwork_image }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /admin/artwork_images/1 or /admin/artwork_images/1.json
    def update
      respond_to do |format|
        if @artwork_image.update(artwork_image_params)
          format.html { redirect_to [:admin, @artwork, @artwork_image], notice: "ArtworkImage was successfully updated." }
          format.json { render :show, status: :ok, location: @artwork_image }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @artwork_image.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /admin/artwork_images/1 or /admin/artwork_images/1.json
    def destroy
      @artwork_image.destroy
      respond_to do |format|
        format.html { redirect_to admin_artwork_artwork_images_url, notice: "ArtworkImage was successfully destroyed." }
        format.json { head :no_content }
      end
    end

    private

    def set_artwork_image
      @artwork_image = ArtworkImage.find(params[:id])
    end

    def set_artwork
      @artwork = Artwork.find(params[:artwork_id])
    end

    def artwork_image_params
      params.require(:artwork_image).permit(:artwork_id, :image_file)
    end

  end
end
