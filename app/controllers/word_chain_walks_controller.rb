class WordChainWalksController < ApplicationController
  def index
    @word_chain_walks = current_user.word_chain_walks.includes(word_chain_walk_steps: { image_attachment: :blob }).order(id: :desc)
  end

  def show
    @word_chain_walk = current_user.word_chain_walks.find(params[:id])

    if @word_chain_walk.finished?
      @word_chain_walk_steps = @word_chain_walk.word_chain_walk_steps
                                                .includes(image_attachment: :blob)
                                                .order(:id)
    else
      @word_chain_walk_step = WordChainWalkStep.new(word_chain_walk: @word_chain_walk)
    end
  end

  def create
    active_word_chain_walk = current_user.active_word_chain_walk

    if active_word_chain_walk
      redirect_to word_chain_walk_path(active_word_chain_walk), alert: "進行中の散歩があります。新しい散歩を始めるには現在の散歩を終了してください。", status: :see_other
      return
    end

    @word_chain_walk = current_user.word_chain_walks.build

    if @word_chain_walk.save
      redirect_to @word_chain_walk, notice: "しりとり散歩を始めました。"
    else
      current_user.reset_active_word_chain_walk
      @word_chain_walks = current_user.word_chain_walks.includes(word_chain_walk_steps: { image_attachment: :blob }).order(id: :desc)
      render :index, status: :unprocessable_entity
    end

  rescue ActiveRecord::RecordNotUnique
    active_word_chain_walk = current_user.reload_active_word_chain_walk

    if active_word_chain_walk
      redirect_to word_chain_walk_path(active_word_chain_walk), alert: "進行中の散歩があります。新しい散歩を始めるには現在の散歩を終了してください。", status: :see_other
    else
      redirect_to root_path, alert: "散歩を開始できませんでした。もう一度お試しください。", status: :see_other
    end
  end

  def destroy
    @word_chain_walk = current_user.word_chain_walks.find(params[:id])
    @word_chain_walk.destroy!

    redirect_to root_path, notice: "しりとり散歩を削除しました。", status: :see_other
  end
end
