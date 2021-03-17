module Admin
  class ImagesController < ApplicationController

    before_action :set_image, only: %i[edit update destroy]
    before_action :set_artwork, only: %i[index new create edit update]

    def index
      @images = Image.where(artwork_id: params[:artwork_id])
    end

    # GET /admin/images/1 or /admin/images/1.json
    def show
    end

    # GET /admin/images/new
    def new
      @image = Image.new
    end

    # GET /admin/images/1/edit
    def edit
    end

    # POST /admin/images or /admin/images.json
    def create
      @image = Image.new(image_params)

      respond_to do |format|
        if @image.save
          format.html { redirect_to admin_artwork_images_url, notice: "Image was successfully created." }
          format.json { render :show, status: :created, location: @image }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @image.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /admin/images/1 or /admin/images/1.json
    def update
      respond_to do |format|
        if @image.update(image_params)
          format.html { redirect_to [:admin, @artwork, @image], notice: "Image was successfully updated." }
          format.json { render :show, status: :ok, location: @image }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @image.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /admin/images/1 or /admin/images/1.json
    def destroy
      @image.destroy
      respond_to do |format|
        format.html { redirect_to admin_artwork_images_url, notice: "Image was successfully destroyed." }
        format.json { head :no_content }
      end
    end

    private

    def set_image
      @image = Image.find(params[:id])
    end

    def set_artwork
      @artwork = Artwork.find(params[:artwork_id])
    end

    def image_params
      params.require(:image).permit(:artwork_id, :image_file)
    end

  end
end
