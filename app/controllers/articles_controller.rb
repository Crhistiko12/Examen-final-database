class ArticlesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  load_and_authorize_resource

  # GET /articles
  def index
    @articles = Article.includes(:user).order(created_at: :desc)
  end

  # GET /articles/:id
  def show
    # @article ya está cargado por load_and_authorize_resource
  end

  # GET /articles/new
  def new
    # @article ya está cargado por load_and_authorize_resource
  end

  # POST /articles
  def create
    @article = current_user.articles.build(article_params)
    authorize! :create, @article

    if @article.save
      redirect_to @article, notice: 'Artículo creado exitosamente.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /articles/:id/edit
  def edit
    # @article ya está cargado por load_and_authorize_resource
  end

  # PATCH/PUT /articles/:id
  def update
    # @article ya está cargado por load_and_authorize_resource
    if @article.update(article_params)
      redirect_to @article, notice: 'Artículo actualizado exitosamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /articles/:id
  def destroy
    # @article ya está cargado por load_and_authorize_resource
    @article.destroy
    redirect_to articles_path, notice: 'Artículo eliminado exitosamente.'
  end

  private

  def article_params
    params.require(:article).permit(:title, :content)
  end
end
