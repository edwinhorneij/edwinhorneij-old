class ArtworksController < BaseController

  before_action :set_artwork, only: %i[show]

  def index
    @artworks = Artwork.kept
  end

  def show
  end

  private

  def set_artwork
    @artwork = if params[:id].present?
      Artwork.friendly.find(params[:id])
    else
      Artwork.kept.first
    end
  end

end
