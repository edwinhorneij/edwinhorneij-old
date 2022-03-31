class ArtworksController < BaseController

  before_action :set_artwork, only: %i[show]

  def index
    @artworks = Artwork.kept
  end

  def show; end

  private

  def set_artwork
    @artwork = Artwork.friendly.find(params[:id])
  end

end
