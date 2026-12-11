module WordChainWalksHelper
  def latest_step_from(steps)
    steps.max_by(&:id)
  end

  def formatted_elapsed_time(seconds)
    minutes = [ seconds.to_i, 0 ].max / 60
    return "1分未満" if minutes.zero?

    hours, remaining_minutes = minutes.divmod(60)
    return "#{minutes}分" if hours.zero?

    [ "#{hours}時間", ("#{remaining_minutes}分" if remaining_minutes.positive?) ].compact.join(" ")
  end

  def formatted_allowed_start_chars(chars)
    chars.map { |char| "「#{char}」" }.join
  end

  def walk_map_locations(word_chain_walk, steps)
    steps.reverse_each.with_index(1).filter_map do |step, number|
      next unless step.located?
      {
        number: number,
        word: step.word,
        latitude: step.latitude,
        longitude: step.longitude,
        image: word_chain_walk_word_chain_walk_step_image_path(word_chain_walk, step, variant: :thumbnail),
        id: step.id,
        url: word_chain_walk_word_chain_walk_step_path(word_chain_walk, step)
      }
    end
  end
end
