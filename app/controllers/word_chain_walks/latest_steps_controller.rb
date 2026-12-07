class WordChainWalks::LatestStepsController < ApplicationController
  def destroy
    @word_chain_walk = current_user.word_chain_walks.find(params[:word_chain_walk_id])

    if @word_chain_walk.finished?
      redirect_to word_chain_walk_path(@word_chain_walk),
                  alert: "完了済みの散歩の記録は削除できません。",
                  status: :see_other
      return
    end

    @word_chain_walk.latest_step&.destroy!

    redirect_to word_chain_walk_path(@word_chain_walk),
                notice: "直前の記録を削除しました。",
                status: :see_other
  end
end
