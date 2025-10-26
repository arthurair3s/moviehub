class ImportBatchesController < ApplicationController
  before_action :authenticate_user!

  def new
    @import_batch = ImportBatch.new
  end

  def create
    @import_batch = current_user.import_batches.build(import_batch_params)

    if @import_batch.save
      # Dispara o job em segundo plano responsável por processar o arquivo de importação
      MoviesImportJob.perform_later(@import_batch.id, current_user.id)
      redirect_to import_batch_path(@import_batch), notice: t("import_batches.flash.started")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    # Garante que apenas o dono da importação possa visualizar seu lote
    @import_batch = current_user.import_batches.find(params[:id])
  end

  private

  def import_batch_params
    params.require(:import_batch).permit(:file, :enrich_with_ai)
  end
end
