class MoveLog < ApplicationRecord
  belongs_to :game
  belongs_to :user

  def to_s
    "#{user.name}: #{piece}#{captured_char}#{to}"
  end

  private

  def captured_char
    return '' unless capture?

    'x'
  end
end
