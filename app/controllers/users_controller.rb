class UsersController < ApplicationController
  # 【推奨】Deviseの認証済みユーザーのみアクセス可能にする
  before_action :authenticate_user! 

  def show
    @user = User.find(params[:id])
    
    # 【推奨】自分のページ以外へのアクセスを禁止する（セキュリティ強化）
    unless @user == current_user
      redirect_to root_path, alert: "アクセス権限がありません。"
    end
  end
end