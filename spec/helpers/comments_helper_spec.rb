# spec/helpers/comments_helper_spec.rb
require "rails_helper"

RSpec.describe CommentsHelper, type: :helper do
  before { I18n.locale = :en }

  let(:user)  { User.create!(name: "Arthur", email: "arthur@example.com", password: "123456") }
  let(:movie) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 120, user: user) }
  let(:comment) { Comment.create!(content: "Excelente filme!", movie: movie, user: user, created_at: 2.hours.ago) }

  # =====================
  # 🔹 comment_timestamp
  # =====================
  describe "#comment_timestamp" do
    before { I18n.locale = :en }

    it "retorna texto com tempo relativo e sufixo 'atrás'" do
      result = helper.comment_timestamp(comment)
      expect(result).to include("atrás")
      expect(result).to include("about")
    end
  end

  # =====================
  # 🔹 display_comment_author
  # =====================
  describe "#display_comment_author" do
    before { I18n.locale = :en }

    it "exibe nome e iniciais do autor" do
      html = helper.display_comment_author(comment)
      expect(html).to include(user.display_name)
      expect(html).to include(user.display_name[0].upcase)
    end
  end

  # =====================
  # 🔹 comment_delete_button
  # =====================
  describe "#comment_delete_button" do
    before { I18n.locale = :en }

    it "retorna nil se o usuário não estiver logado" do
      allow(helper).to receive(:user_signed_in?).and_return(false)
      expect(helper.comment_delete_button(comment)).to be_nil
    end

    it "retorna nil se o usuário não for o autor" do
      outro = User.create!(name: "Outro", email: "outro@example.com", password: "123456")
      allow(helper).to receive(:user_signed_in?).and_return(true)
      allow(helper).to receive(:current_user).and_return(outro)
      expect(helper.comment_delete_button(comment)).to be_nil
    end

    it "retorna botão se o usuário for o autor" do
      allow(helper).to receive(:user_signed_in?).and_return(true)
      allow(helper).to receive(:current_user).and_return(user)
      html = helper.comment_delete_button(comment)
      expect(html).to include("Excluir")
      expect(html).to include("method=\"post\"")
    end
  end

  # =====================
  # 🔹 comments_count_badge
  # =====================
  describe "#comments_count_badge" do
    before { I18n.locale = :en }

    it "retorna nil se o filme não tiver comentários" do
      movie.comments.destroy_all
      expect(helper.comments_count_badge(movie)).to be_nil
    end

    it "exibe badge com contagem e palavra 'comentário(s)'" do
      Comment.create!(content: "Teste", movie: movie, user: user)
      html = helper.comments_count_badge(movie)
      expect(html).to include("comentário")
      expect(html).to include(movie.comments.count.to_s)
    end
  end

  # =====================
  # 🔹 no_comments_message
  # =====================
  describe "#no_comments_message" do
    before { I18n.locale = :en }

    it "exibe a mensagem padrão quando não há comentários" do
      html = helper.no_comments_message
      expect(html).to include("Nenhum comentário ainda")
      expect(html).to include("Seja o primeiro a compartilhar sua opinião")
    end
  end
end
