class ArticlesController < ApplicationController

  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def show
    @article = Article.find_by(id: params[:id])
  end

  def create
    @article = Article.new(permitted_params)
    if @article.save
      redirect_to article_path(@article)
    end
  end

  private

  def permitted_params
    params.require(:article).permit(:title, :description)
  end

end
