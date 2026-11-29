class Diary < ApplicationRecord
  belongs_to :user
  belongs_to :poem, optional: true

  validates :title, presence: true, length: { maximum: 255 }
  validates :body, presence: true
  validates :written_on, presence: true

  before_save :assign_matched_poem, if: -> { will_save_change_to_title? || will_save_change_to_body? }

  private

  def assign_matched_poem
    self.poem = PoemMatcher.call(self)
  end
end
