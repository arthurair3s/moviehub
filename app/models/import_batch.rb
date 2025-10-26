class ImportBatch < ApplicationRecord
  belongs_to :user
  has_one_attached :file

  enum :status, { pending: 0, processing: 1, completed: 2, failed: 3 }

  validates :file, presence: true
  validate :file_must_be_csv

  private

  def file_must_be_csv
    return unless file.attached?

    content_type = file.blob.content_type
    allowed_types = %w[text/csv application/csv application/vnd.ms-excel text/comma-separated-values]

    # Garante que apenas arquivos CSV sejam aceitos para importação
    unless allowed_types.include?(content_type)
      errors.add(:file, I18n.t("import_batches.errors.invalid_file_type"))
    end
  end
end
