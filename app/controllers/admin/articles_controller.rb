module Admin
  class ArticlesController < Admin::BaseController

    before_action :set_article, only: %i[ edit update destroy deactivate reactivate ]

    def index
      @articles = Article.all
    end

    def new
      @article = Article.new
    end

    def edit; end

    def create
      @article = Article.new(article_params)
      if @article.save
        flash[:notice] = 'Article created.'
        redirect_to edit_admin_article_path(@article)
      else
        render [:admin, :new], status: :unprocessable_entity
      end
    end

    def update
      if @article.update(article_params)
        flash[:notice] = 'Article updated.'
        redirect_to edit_admin_article_path(@article)
      else
        render [:admin, :edit], status: :unprocessable_entity
      end
    end

    def destroy
      @article.destroy
      flash[:notice] = 'Article deleted.'
      redirect_to admin_articles_path
    end

    def deactivate
      @article.discard
      flash[:notice] = 'Article deactivated.'
      redirect_to admin_articles_path
    end

    def reactivate
      @article.undiscard
      flash[:notice] = 'Article reactivated.'
      redirect_to admin_articles_path
    end

    private

    def set_article
      @article = Article.friendly.find(params[:id])
    end

    def article_params
      params.require(:article).permit(:title, :body, :content)
    end

  end
end
