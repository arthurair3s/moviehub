class MoviesImportJob < ApplicationJob
  queue_as :default

  def perform(import_batch_id, user_id)
    batch = ImportBatch.find(import_batch_id)
    user  = User.find(user_id)

    batch.update!(status: :processing)

    results = { total: 0, success: 0, errors: [] }
    tempfile = download_to_tempfile(batch.file)

    # Processa o CSV linha a linha (com índice iniciando em 2 para refletir o número da linha real)
    CSV.foreach(tempfile.path, headers: true).with_index(2) do |row, line_number|
      results[:total] += 1

      begin
        movie = build_movie_from_row(row, user)

        # Ativa o enriquecimento com IA apenas quando habilitado e necessário
        if batch.enrich_with_ai && needs_ai_enrichment?(movie, row)
          movie = Movies::EnrichmentService.new(movie).call
        end

        movie.save!
        results[:success] += 1
      rescue => e
        # Mantém o controle de falhas específicas por linha
        results[:errors] << { row: line_number, title: row["title"], error: e.message }
      end
    end

    batch.update!(status: :completed, results:)
    UserMailer.import_completed(user, batch.id).deliver_later
  rescue => e
    batch.update!(status: :failed, results: { error: e.message })
    UserMailer.import_failed(user, batch.id).deliver_later
  ensure
    tempfile.close! if tempfile
  end

  private

  def download_to_tempfile(attachment)
    file = Tempfile.new([ "import", ".csv" ], binmode: true)
    attachment.download { |chunk| file.write(chunk) }
    file.flush
    file
  end

  def build_movie_from_row(row, user)
    attrs = {
      title:    safe_strip(row["title"]),
      synopsis: safe_strip(row["synopsis"]),
      year:     safe_int(row["year"]),
      user:     user
    }

    movie = user.movies.new(attrs)

    if (category_name = safe_strip(row["category"])).present?
      category = Category.find_by("LOWER(name) = ?", category_name.downcase)
      movie.categories << category if category
    end

    if (poster_url = safe_strip(row["poster_url"])).present?
      attach_poster_from_url(movie, poster_url)
    end

    movie
  end

  def attach_poster_from_url(movie, url)
    io = URI.open(url)
    filename = File.basename(URI.parse(url).path.presence || "poster.jpg")
    movie.poster.attach(io: io, filename: filename)
  rescue => e
    Rails.logger.warn("[MoviesImportJob] Poster download failed (#{url}): #{e.message}")
  end

  def needs_ai_enrichment?(movie, row)
    # Determina se o filme precisa ser completado pela IA (sem sinopse ou categoria)
    movie.synopsis.blank? || (row["category"].blank? && movie.categories.empty?)
  end

  def safe_strip(val)
    val.is_a?(String) ? val.strip : val
  end

  def safe_int(val)
    Integer(val) rescue nil
  end
end
