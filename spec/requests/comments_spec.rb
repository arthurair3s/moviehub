require "rails_helper"

RSpec.describe "Comments", type: :request do
  before { I18n.locale = :en }

  let(:user) { User.create!(name: "Arthur", email: "arthur@example.com", password: "123456") }
  let(:other_user) { User.create!(name: "Outro", email: "outro@example.com", password: "123456") }
  let!(:movie) { Movie.create!(title: "Matrix", director: "Wachowski", year: 1999, duration: 120, user: user) }

  describe "POST /movies/:movie_id/comments" do
    context "quando o usuário está autenticado" do
      it "cria comentário com sucesso" do
        sign_in user
        expect {
          post movie_comments_path(movie_id: movie.id, locale: I18n.locale), params: {
            comment: { content: "Ótimo filme!" }
          }
        }.to change(Comment, :count).by(1)

        expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
        follow_redirect!
        expect(response.body).to include(I18n.t("controllers.comments.created_success"))
      end

      it "retorna erro se o comentário for inválido" do
        sign_in user
        post movie_comments_path(movie_id: movie.id, locale: I18n.locale), params: {
          comment: { content: "" }
        }
        expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
        follow_redirect!
        expect(response.body).to include(I18n.t("controllers.comments.created_error", errors: anything))
      end
    end

    context "quando o usuário é anônimo" do
      it "cria comentário se tiver nome anônimo válido" do
        expect {
          post movie_comments_path(movie_id: movie.id, locale: I18n.locale), params: {
            comment: { content: "Bom filme!", anonymous_name: "Visitante" }
          }
        }.to change(Comment, :count).by(1)

        expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
        follow_redirect!
        expect(response.body).to include(I18n.t("controllers.comments.created_success"))
      end

      it "impede comentário sem nome anônimo" do
        post movie_comments_path(movie_id: movie.id, locale: I18n.locale), params: {
          comment: { content: "Sem nome" }
        }
        expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
        follow_redirect!
        expect(response.body).to include(I18n.t("controllers.comments.name_required"))
      end
    end
  end

  describe "DELETE /movies/:movie_id/comments/:id" do
    it "permite que o autor autenticado exclua seu comentário" do
      sign_in user
      comment = Comment.create!(content: "Comentário", movie: movie, user: user)
      expect {
        delete movie_comment_path(movie_id: movie.id, id: comment.id, locale: I18n.locale)
      }.to change(Comment, :count).by(-1)
      expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
      follow_redirect!
      expect(response.body).to include(I18n.t("controllers.comments.deleted_success"))
    end

    it "bloqueia exclusão de outro usuário" do
      comment = Comment.create!(content: "Comentário", movie: movie, user: user)
      sign_in other_user
      delete movie_comment_path(movie_id: movie.id, id: comment.id, locale: I18n.locale)
      expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
      follow_redirect!
      expect(response.body).to include(I18n.t("controllers.comments.delete_forbidden"))
      expect(Comment.exists?(comment.id)).to be true
    end

    it "bloqueia exclusão de comentário anônimo" do
      sign_in user
      comment = Comment.create!(content: "Comentário anônimo", movie: movie, anonymous_name: "Visitante", user: nil)
      delete movie_comment_path(movie_id: movie.id, id: comment.id, locale: I18n.locale)
      expect(response).to redirect_to(movie_path(movie, locale: I18n.locale))
      follow_redirect!
      expect(response.body).to include(I18n.t("controllers.comments.delete_forbidden"))
      expect(Comment.exists?(comment.id)).to be true
    end
  end
end
