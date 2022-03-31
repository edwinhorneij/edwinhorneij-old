class ArticlesController < BaseController

  def index
    @articles = Article.kept
  end

  def show
    @article = Article.friendly.find(params[:id])
  end

end
