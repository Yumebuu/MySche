class Like < ApplicationRecord
  belongs_to :blog
  
  belongs_to :user
  # ⚠️ 修正: Tweet ではなく Blog に関連付ける
  
  # ⚠️ 修正: 検証も tweet_id ではなく blog_id に変更
  
  # 以前のコードの残骸は削除またはコメントアウト
  # belongs_to :tweet # 削除
  validates_uniqueness_of :blog_id, scope: :user_id 
end
