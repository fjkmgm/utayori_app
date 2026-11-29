require "rails_helper"

RSpec.describe PoemMatcher do
  let!(:kw_autumn) { Keyword.create!(name: "秋") }
  let!(:kw_moon) { Keyword.create!(name: "月") }
  let!(:poem1) { create(:poem, number: 1, poet: "天智天皇") }
  let!(:poem2) { create(:poem, number: 23, poet: "大江千里") }

  before do
    poem1.keywords << kw_autumn
    poem2.keywords << [ kw_autumn, kw_moon ]
  end

  describe ".call" do
    it "タイトルや本文に含まれるキーワードが最も多い和歌を返すこと" do
      diary = build(:diary, title: "秋の夜長", body: "きれいな月が見えた。")
      expect(described_class.call(diary)).to eq poem2
    end

    it "一致するキーワードがない場合はnilを返すこと" do
      diary = build(:diary, title: "春の朝", body: "桜が咲いていた。")
      expect(described_class.call(diary)).to be_nil
    end
  end
end
