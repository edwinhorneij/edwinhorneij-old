module Admin
  class ArtworksController < Admin::BaseController

    before_action :set_artwork, only: %i[edit update destroy]

    def index
      @artworks = Artwork.all
    end

    def new
      @artwork = Artwork.new
    end

    def edit; end

    # POST /artworks or /artworks.json
    def create
      @artwork = Artwork.new(artwork_params)

      respond_to do |format|
        if @artwork.save
          format.html { redirect_to edit_admin_artwork_path @artwork, notice: "Artwork was successfully created." }
          format.json { render :edit, status: :created, location: @artwork }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @artwork.errors, status: :unprocessable_entity }
        end
      end
    end

    # PATCH/PUT /artworks/1 or /artworks/1.json
    def update
      respond_to do |format|
        if @artwork.update(artwork_params)
          format.html { redirect_to edit_admin_artwork_path @artwork, notice: "Artwork was successfully updated." }
          format.json { render :edit, status: :ok, location: @artwork }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @artwork.errors, status: :unprocessable_entity }
        end
      end
    end

    # DELETE /artworks/1 or /artworks/1.json
    def destroy
      @artwork.destroy
      respond_to do |format|
        format.html { redirect_to admin_artworks_path, notice: "Artwork was successfully destroyed." }
        format.json { head :no_content }
      end
    end

    private

    def set_artwork
      @artwork = Artwork.find(params[:id])
    end

    def artwork_params
      params.require(:artwork).permit(:title, :creation_date, :notes)
    end
  end

end
