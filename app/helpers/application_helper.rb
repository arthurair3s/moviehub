module ApplicationHelper
  def page_title(title = nil)
    base_title = "CineArchive - Seu Blog de Filmes Cult"
    title.present? ? "#{title} | #{base_title}" : base_title
  end

  def breadcrumb(*items)
    # Gera a trilha de navegação (breadcrumb) com separadores estilizados
    content_tag :nav, class: "breadcrumb" do
      content_tag :ol, class: "flex items-center space-x-2 text-sm" do
        items.map do |item|
          content_tag :li, class: "flex items-center" do
            if item == items.last
              content_tag :span, item, class: "text-flame"
            else
              safe_join([
                content_tag(:span, item, class: "text-timberwolf hover:text-flame"),
                content_tag(:span, "›", class: "mx-2 text-timberwolf")
              ])
            end
          end
        end.join.html_safe
      end
    end
  end

  def release_year_badge(year)
    content_tag :span, year, class: "release-year-badge"
  end

  def current_page_class(path)
    "current-page" if current_page?(path)
  end
end
