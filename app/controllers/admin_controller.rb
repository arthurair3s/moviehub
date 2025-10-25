class AdminController < ApplicationController
  before_action :authenticate_user! # ou um token simples, se quiser
  def fix_duplicates
    removed = 0
    Category.group(:name).having("count(*) > 1").count.each do |name, _|
      dupes = Category.where(name: name).offset(1)
      removed += dupes.size
      dupes.destroy_all
    end
    render plain: "✅ #{removed} duplicatas removidas."
  end
end
