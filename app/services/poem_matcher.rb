class PoemMatcher
  def self.call(diary)
    new(diary).call
  end

  def initialize(diary)
    @diary = diary
  end

  def call
    text = "#{@diary.title} #{@diary.body}"
    matched_keywords = Keyword.includes(:poems).select { |kw| text.include?(kw.name) }
    return nil if matched_keywords.empty?

    poem_scores = Hash.new(0)
    matched_keywords.each do |keyword|
      keyword.poems.each do |poem|
        poem_scores[poem] += 1
      end
    end

    poem_scores.max_by { |_poem, count| count }&.first
  end
end
