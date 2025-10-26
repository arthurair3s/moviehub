ActiveRecord::Schema[8.0].define(version: 2025_10_26_160146) do
  enable_extension "pg_catalog.plpgsql"

  # Active Storage
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"],
            name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"],
            name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  # Categorias e associação com filmes
  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "key"
    t.index ["key"], name: "index_categories_on_key", unique: true
    t.index ["name"], name: "index_categories_on_name"
  end

  create_table "categories_movies", force: :cascade do |t|
    t.bigint "movie_id", null: false
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_categories_movies_on_category_id"
    t.index ["movie_id", "category_id"],
            name: "index_categories_movies_on_movie_id_and_category_id", unique: true
  end

  # Comentários (associados a filmes e opcionalmente a usuários)
  create_table "comments", force: :cascade do |t|
    t.text "content"
    t.bigint "movie_id", null: false
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "anonymous_name"
    t.index ["movie_id"], name: "index_comments_on_movie_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  # Importações de CSV (controle de lotes)
  create_table "import_batches", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.integer "status", default: 0, null: false
    t.boolean "enrich_with_ai", default: false, null: false
    t.jsonb "results", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_import_batches_on_user_id"
  end

  # Filmes
  create_table "movies", force: :cascade do |t|
    t.string "title", null: false
    t.text "synopsis"
    t.integer "year", null: false
    t.integer "duration", null: false
    t.string "director", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.date "release_date"
    t.jsonb "translations"
    t.index ["user_id"], name: "index_movies_on_user_id"
  end

  # Usuários (autenticados via Devise)
  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name", limit: 100
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"],
            name: "index_users_on_reset_password_token", unique: true
  end

  # Relações de chave estrangeira
  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "categories_movies", "categories"
  add_foreign_key "categories_movies", "movies"
  add_foreign_key "comments", "movies"
  add_foreign_key "comments", "users"
  add_foreign_key "import_batches", "users"
  add_foreign_key "movies", "users"
end
