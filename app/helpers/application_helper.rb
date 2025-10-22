module ApplicationHelper
  # Helper para título da página
  def page_title(title = nil)
    base_title = "CineArchive - Seu Blog de Filmes Cult"
    if title.present?
      "#{title} | #{base_title}"
    else
      base_title
    end
  end

  # Helper para breadcrumb (navegação hierárquica)
  def breadcrumb(*items)
    content_tag :nav, class: "breadcrumb" do
      content_tag :ol, class: "flex items-center space-x-2 text-sm" do
        items.map do |item|
          content_tag :li, class: "flex items-center" do
            if item == items.last
              content_tag :span, item, class: "text-flame"
            else
              safe_join([ content_tag(:span, item, class: "text-timberwolf hover:text-flame"),
                        content_tag(:span, "›", class: "mx-2 text-timberwolf") ])
            end
          end
        end.join.html_safe
      end
    end
  end

  # Helper para citações aleatórias de filmes (easter eggs)
  def random_movie_quote
    quotes = [
      "I'll be back. - The Terminator",
      "May the Force be with you. - Star Wars",
      "You talking to me? - Taxi Driver",
      "Here's looking at you, kid. - Casablanca",
      "You can't handle the truth! - A Few Good Men",
      "I see dead people. - The Sixth Sense",
      "Why so serious? - The Dark Knight",
      "I feel the need... the need for speed! - Top Gun"
    ]
    quotes.sample
  end

  # Helper para badge do ano de lançamento
  def release_year_badge(year)
    content_tag :span, year, class: "release-year-badge"
  end

  # Helper para verificar se é a página atual (ativação de links de navegação)
  def current_page_class(path)
    "current-page" if current_page?(path)
  end
end
