module Admin
  class ArticlesController < Admin::BaseController

    before_action :set_article, only: %i[ edit update destroy ]

    def index
      @articles = Article.all
    end

    def new
      @article = Article.new
    end

    def edit
    end

    def create
      @article = Article.new(article_params)
      if @article.save
        redirect_to edit_admin_article_path(@article), notice: "Article was successfully created."
      else
        render [:admin, :new], status: :unprocessable_entity
      end
    end

    def update
      if @article.update(article_params)
        redirect_to edit_admin_article_path(@article), notice: "Article was successfully updated."
      else
        render [:admin, :edit], status: :unprocessable_entity
      end
    end

    def destroy
      @article.destroy
      redirect_to admin_articles_path, notice: "Article was successfully destroyed."
    end

    private

    def set_article
      @article = Article.find(params[:id])
    end

    def article_params
      params.require(:article).permit(:title, :body, :content)
    end

  end
end
