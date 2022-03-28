class ArtworksController < BaseController

  before_action :set_artwork, only: %i[show]

  def index
    @artworks = Artwork.all
  end

  def show; end

  private

  def set_artwork
    @artwork = Artwork.find(params[:id])
  end

end
