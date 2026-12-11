require 'rails_helper'

RSpec.describe WordChainWalksHelper, type: :helper do
  describe '#latest_step_from' do
    it 'idが最大の記録を返すこと' do
      first_step = FactoryBot.build_stubbed(:word_chain_walk_step, id: 1)
      latest_step = FactoryBot.build_stubbed(:word_chain_walk_step, id: 2)

      expect(helper.latest_step_from([ latest_step, first_step ])).to eq(latest_step)
    end

    it '記録がない場合はnilを返すこと' do
      expect(helper.latest_step_from([])).to be_nil
    end
  end

  describe '#formatted_elapsed_time' do
    it '所要時間を分単位で読みやすく表示すること' do
      expect(helper.formatted_elapsed_time(5400)).to eq('1時間 30分')
    end

    it '1分未満、分のみ、時間のみ、日をまたぐ時間を表示すること' do
      { 0 => "1分未満", 59 => "1分未満", 60 => "1分", 1500 => "25分", 3600 => "1時間", 90000 => "25時間" }.each do |seconds, label|
        expect(helper.formatted_elapsed_time(seconds)).to eq(label)
      end
    end
  end

  describe '#formatted_allowed_start_chars' do
    it '許容する文字が「」で区切られて表示されること' do
      user = FactoryBot.create(:user)
      word_chain_walk = FactoryBot.create(:word_chain_walk, user: user, start_char: "ほ")

      expect(helper.formatted_allowed_start_chars(word_chain_walk.allowed_start_chars)).to eq('「ぼ」「ぽ」')
    end
  end

  describe '#walk_map_locations' do
    it '位置情報がある記録の地図用データを元の記録番号と記録順で返すこと' do
      word_chain_walk = FactoryBot.build_stubbed(:word_chain_walk)
      first_step = FactoryBot.build_stubbed(:word_chain_walk_step, word_chain_walk: word_chain_walk, word: 'りんご', latitude: 35.6812, longitude: 139.7671)
      second_step = FactoryBot.build_stubbed(:word_chain_walk_step, word_chain_walk: word_chain_walk, word: 'ごりら')
      third_step = FactoryBot.build_stubbed(:word_chain_walk_step, word_chain_walk: word_chain_walk, word: 'らっぱ', latitude: 35.6895, longitude: 139.6917)

      locations = helper.walk_map_locations(word_chain_walk, [ third_step, second_step, first_step ])

      expect(locations.pluck(:number)).to eq([ 1, 3 ])
      expect(locations.pluck(:id)).to eq([ first_step.id, third_step.id ])
    end
  end
end
