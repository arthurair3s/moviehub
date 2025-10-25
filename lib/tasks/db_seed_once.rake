namespace :db do
  desc "Executa seeds apenas se ainda não existirem categorias"
  task seed_once: :environment do
    if Category.exists?
      puts "Categorias já existentes — seeds ignoradas."
    else
      Rake::Task["db:seed"].invoke
    end
  end
end
