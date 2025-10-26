# 🎬 MovieHub  
### Catálogo de Filmes com IA, Autenticação e Internacionalização  

[![Ruby on Rails](https://img.shields.io/badge/Ruby%20on%20Rails-8.0-red?logo=rubyonrails)](https://rubyonrails.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue?logo=postgresql)](https://www.postgresql.org/)
[![Deploy](https://img.shields.io/badge/🚀_Deploy-Render-green)](https://moviehub-49ta.onrender.com)
[![AI Powered](https://img.shields.io/badge/🤖_Powered_by-AI-blueviolet)](#-integração-com-ia)
[![License](https://img.shields.io/badge/license-MIT-lightgrey)](#)

---

## 📚 Sumário
- [📖 Sobre o Projeto](#-sobre-o-projeto)
- [⚙️ Funcionalidades](#️-funcionalidades)
- [🌐 Deploy](#-deploy)
- [🧩 Tecnologias Utilizadas](#-tecnologias-utilizadas)
- [🏗️ Arquitetura do Projeto](#️-arquitetura-do-projeto)
- [🚀 Como Rodar Localmente](#-como-rodar-localmente)
- [🌍 Internacionalização (I18n)](#-internacionalização-i18n)
- [🧠 Integração com IA](#-integração-com-ia)
- [📦 Seeds e Banco de Dados](#-seeds-e-banco-de-dados)
- [🧩 Próximos Passos](#-próximos-passos)
- [👨‍💻 Autor](#-autor)

---

## 📖 Sobre o Projeto

**MovieHub** é uma aplicação web desenvolvida em **Ruby on Rails 8**.  
O projeto tem como objetivo criar um **catálogo de filmes completo**, com sistema de autenticação, comentários, categorias, upload de imagens, suporte a múltiplos idiomas e integração com IA.

💡 O foco do desenvolvimento foi:
- Escalabilidade e clareza no código (seguindo o *Rails Way*);
- Segurança e controle de acesso;
- Interface intuitiva e moderna com **TailwindCSS**;
- Internacionalização completa;
- Deploy profissional na **Render** com **PostgreSQL**.

---

...
## 🚀 Como rodar localmente

### 🧰 Pré-requisitos
- **Ruby** 3.4+
- **Rails** 8.0+
- **PostgreSQL**
- Node.js e Yarn
- Git instalado

### 🧩 PASSOS
```bash
# 1. Clonar o repositório
git clone https://github.com/arthurair3s/moviehub.git
cd moviehub

# 2. Instalar dependências
bundle install
yarn install

# 3. Criar e migrar o banco de dados
rails db:create db:migrate db:seed

# 4. Iniciar o servidor
rails s

# 5. Acessar no navegador
# http://localhost:3000
```

## ⚙️ Funcionalidades

### 🧑‍💻 Área Pública
- Listagem paginada de filmes (6 por página), do mais novo ao mais antigo;
- Detalhes completos de cada filme (título, sinopse, ano, duração, diretor);
- Adição de comentários **anônimos** (nome + conteúdo);
- Comentários exibidos do mais recente ao mais antigo;
- Alternância de idioma entre 🇧🇷 Português e 🇺🇸 Inglês.

### 🔐 Área Autenticada
- Autenticação de usuários com **Devise**;
- Cadastro, login, logout e recuperação de senha;
- Edição de perfil e alteração de senha;
- Criação, edição e exclusão de filmes (restrito ao autor);
- Comentários autenticados com nome vinculado ao usuário.

### 🏷️ Funcionalidades Extras Implementadas
- **Categorias de filmes**, com relacionamento `has_many :through`;
- **Busca e filtros** por título, diretor, categoria e ano;
- **Upload de pôster** com Active Storage;
- **Pré-visualização dinâmica** de imagem no formulário (UX aprimorada);
- **Internacionalização (I18n)** de toda a interface e textos;
- **Integração com IA** para preencher automaticamente:
  - Sinopse  
  - Diretor  
  - Duração  
  - Ano de lançamento  
- **Verificação automática de tradução** ao editar filmes;
- **Painel administrativo** para sincronização de categorias;
- Estrutura escalável para futura importação via CSV e processamento assíncrono.

---

## 🌐 Deploy

🔗 Aplicação online:  
👉 **[https://moviehub-49ta.onrender.com](https://moviehub-49ta.onrender.com)**

📦 Repositório GitHub:  
👉 **[https://github.com/arthurair3s/moviehub](https://github.com/arthurair3s/moviehub)**

**Infraestrutura:**
- Render (Deploy e PostgreSQL)
- Rails 8.0.3
- Ruby 3.4.7
- TailwindCSS + ESBuild
- Active Storage para upload

---

## 🧩 Tecnologias Utilizadas

| Camada | Tecnologias |
|--------|--------------|
| **Backend** | Ruby on Rails 8, ActiveRecord, Devise, I18n |
| **Banco de Dados** | PostgreSQL |
| **Frontend** | TailwindCSS, HTML5, JavaScript (ESBuild), ERB Templates |
| **Infraestrutura** | Render, Active Storage |
| **IA / Automação** | Integração com API de IA (OpenAI) |
| **Internacionalização** | I18n (pt-BR, en) |

---

## 🏗️ Arquitetura do Projeto

O MovieHub segue uma arquitetura **MVC (Model-View-Controller)** organizada e expandida com camadas auxiliares para escalabilidade.

```text
app/
 ├── models/                # Camada de domínio e regras de negócio
 │    ├── movie.rb          # Modelo principal (tradução, validações, relacionamentos)
 │    ├── user.rb           # Usuários (Devise)
 │    ├── comment.rb        # Comentários
 │    ├── category.rb       # Categorias
 │    └── categories_movie.rb
 │
 ├── controllers/           # Camada de controle e regras de fluxo
 │    ├── movies_controller.rb
 │    ├── comments_controller.rb
 │    ├── users_controller.rb
 │    └── admin/maintenance_controller.rb
 │
 ├── services/              # Integrações externas e lógicas isoladas
 │    └── ai_movie_service.rb
 │
 ├── views/                 # Templates HTML (ERB)
 │    ├── movies/
 │    ├── layouts/
 │    ├── devise/
 │    └── shared/
 │
 ├── assets/stylesheets/    # Estilos com Tailwind
 ├── locales/               # Traduções (pt-BR.yml, en.yml)
 └── db/                    # Migrações, seeds e schema

```






























# 5. Acessar no navegador
# http://localhost:3000
