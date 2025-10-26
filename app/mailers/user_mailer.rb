class UserMailer < ApplicationMailer
  def import_completed(user, batch_id)
    @user  = user
    @batch = ImportBatch.find(batch_id)
    mail(to: @user.email, subject: I18n.t("mailers.import.completed.subject"))
  end

  def import_failed(user, batch_id)
    @user  = user
    @batch = ImportBatch.find(batch_id)
    mail(to: @user.email, subject: I18n.t("mailers.import.failed.subject"))
  end
end
