class WordChainWalks::MapsController < ApplicationController
  def show
    @word_chain_walk = current_user.word_chain_walks.finished.find(params[:word_chain_walk_id])

    @word_chain_walk_steps = @word_chain_walk.word_chain_walk_steps.includes(image_attachment: :blob).order(id: :desc)

    if @word_chain_walk_steps.none?(&:located?)
      redirect_to @word_chain_walk, alert: "位置情報が記録されていないため、地図を表示できません。"
      return
    end

    @selected_step = @word_chain_walk_steps.find do |step|
      step.id.to_s == params[:selected_step] && step.located?
    end
  end
end
