class Blog < ApplicationRecord
  # ユーザー投稿者との関連付けを追加
  belongs_to :user
  
  # いいねとの関連付けを追加
  has_many :likes, dependent: :destroy
  has_many :liked_users, through: :likes, source: :user

end
