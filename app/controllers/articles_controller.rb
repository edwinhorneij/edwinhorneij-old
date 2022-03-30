class ArticlesController < BaseController

  def index
    @articles = Article.kept
  end

  def show
    @article = Article.find(params[:id])
  end

end
