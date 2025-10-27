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
- [🌐 Deploy](#-deploy)
- [🚀 Como Rodar Localmente](#-como-rodar-localmente)
- [⚙️ Funcionalidades](#️-funcionalidades)
- [🧩 Tecnologias Utilizadas](#-tecnologias-utilizadas)
- [🏗️ Arquitetura do Projeto](#️-arquitetura-do-projeto)
- [🌍 Internacionalização (I18n)](#-internacionalização-i18n)
- [🧠 Integração com IA](#-integração-com-ia)
- [📦 Seeds e Banco de Dados](#-seeds-e-banco-de-dados)
- [🧪 Testes Automatizados](#-testes-automatizados)
- [🧩 Próximos Passos](#-próximos-passos)
- [👨‍💻 Autor](#-autor)

---

## 📖 Sobre o Projeto

**MovieHub** é uma aplicação web desenvolvida em **Ruby on Rails 8**.  
O projeto tem como objetivo criar um **catálogo de filmes completo**, com sistema de autenticação, comentários, categorias, upload de imagens, suporte a múltiplos idiomas e integração com IA.

💡 O foco do desenvolvimento foi:

- Escalabilidade e clareza no código (seguindo o _Rails Way_);
- Segurança e controle de acesso;
- Interface intuitiva e moderna com **TailwindCSS**;
- Internacionalização completa;
- Deploy profissional na **Render** com **PostgreSQL**.

---

## 🌐 Deploy

🔗 Aplicação online:  
👉 **[https://moviehub-49ta.onrender.com/](https://moviehub-49ta.onrender.com/)**

- <sub> A primeira vez que acessar o projeto pode demorar alguns segundos — o servidor Render entra em modo de hibernação quando está inativo.</sub>

📦 Repositório GitHub:  
👉 **[https://github.com/arthurair3s/moviehub](https://github.com/arthurair3s/moviehub)**

---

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

## 🧩 Tecnologias Utilizadas

| Camada                  | Tecnologias                                             |
| ----------------------- | ------------------------------------------------------- |
| **Backend**             | Ruby on Rails 8, ActiveRecord, Devise, I18n             |
| **Banco de Dados**      | PostgreSQL                                              |
| **Frontend**            | TailwindCSS, HTML5, JavaScript (ESBuild), ERB Templates |
| **Infraestrutura**      | Render, Active Storage                                  |
| **IA / Automação**      | Integração com API de IA (OpenAI)                       |
| **Internacionalização** | I18n (pt-BR, en)                                        |

---

## 🏗️ Arquitetura do Projeto

- O MovieHub segue uma arquitetura **MVC (Model-View-Controller)** organizada e expandida com camadas auxiliares para escalabilidade.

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

---

## 🌍 Internacionalização (I18n)

A internacionalização do MovieHub vai **além da simples tradução de interface** — o sistema traduz também **dados dinâmicos** armazenados no banco, como título e sinopse dos filmes.

Essa abordagem garante que a experiência multilíngue seja **consistente tanto na UI quanto no conteúdo**.

### 🧩 Implementação

- Baseada no **I18n nativo do Rails**, com estrutura organizada em `config/locales/pt-BR.yml` e `config/locales/en.yml`.
- As rotas são encapsuladas em um `scope` multilíngue, permitindo URLs localizadas:
  ```ruby
  scope "(:locale)", locale: /pt-BR|en/ do
    root "movies#index"
    resources :movies
  end
  ```

---

## 🧠 Integração com IA

A **integração com Inteligência Artificial** é um dos maiores diferenciais do MovieHub.  
Ela permite **preencher automaticamente as informações de um filme** (como sinopse, diretor, duração e ano) com base apenas no título informado pelo usuário.

Essa funcionalidade foi implementada de forma **modular e segura**, utilizando um **Service Object** independente — `AiMovieService` — que centraliza toda a lógica de integração com a API da OpenAI.

### ⚙️ Como Funciona

1. O usuário informa o **título** de um filme no formulário.
2. O sistema envia esse título para a IA através do serviço `AiMovieService`.
3. A IA retorna os principais dados do filme (sinopse, diretor, duração e ano).
4. O serviço valida e persiste os dados no banco de forma segura.
5. Caso o filme ainda não possua tradução, a IA gera automaticamente **versões em português e inglês** da sinopse e do título.
6. O resultado é exibido instantaneamente no formulário, já traduzido e formatado.

## 📦 Seeds e Banco de Dados

O **MovieHub** utiliza o **PostgreSQL** como banco de dados relacional, estruturado para garantir **integridade, flexibilidade e escalabilidade**.  
A modelagem segue o padrão **1:N** e **N:N**, utilizando _join tables_ para associações entre filmes e categorias, além de armazenar traduções diretamente nos registros dos filmes.

---

### 🗃️ Estrutura do Banco

A seguir, uma visão geral das principais tabelas e seus relacionamentos:

```text
users
│── id
│── email
│── encrypted_password
│── name
│── created_at / updated_at
│
movies
│── id
│── user_id (FK)
│── title
│── synopsis
│── translated_data (JSON)   ← armazena sinopse e título traduzidos
│── director
│── year
│── duration
│── created_at / updated_at
│
categories
│── id
│── name
│── created_at / updated_at
│
categories_movies (join table)
│── id
│── movie_id (FK)
│── category_id (FK)
│
comments
│── id
│── movie_id (FK)
│── user_id (FK opcional)
│── name (para comentários anônimos)
│── content
│── created_at / updated_at
```

---

## 🧪 Testes Automatizados - MovieHub

O MovieHub utiliza **RSpec puro** para testar as principais funcionalidades da aplicação, garantindo estabilidade, segurança e coerência entre os módulos.  
Os testes foram criados para cobrir os pontos mais críticos, incluindo **models**, **requests** e **helpers**.

---

### Model Specs

- **User**
  - Testa validações, associações e métodos (`display_name`, `update_with_password`).

- **Movie**
  - Testa validações, escopos (`recent`, `search`), traduções e callback do `TranslateMovieJob`.

- **Comment**
  - Testa validações, escopo `recent` e métodos (`author_name`, `anonymous?`).

- **Category**
  - Testa validações, associações e método de tradução `translated_name`.

---

### Request Specs

- **UsersController**
  - Testa edição de perfil, atualização de senha e autenticação via Devise.
- **MoviesController**
  - Testa CRUD completo de filmes, autenticação, autorização e integração com IA (`fetch_from_ai`).
- **CommentsController**
  - Testa criação e exclusão de comentários (usuário autenticado e anônimo).

---

### Helper Specs

- **MoviesHelper**
  - Testa formatação de duração (`format_duration`), botões condicionais e mensagens de “sem filmes”.
- **CommentsHelper**
  - Testa exibição de autor, tempo relativo, botão de exclusão e badge de contagem de comentários.
  
---

📦 **Total de arquivos testados:** 9  
🧠 **Abordagem:** basica, direta e sem gems adicionais.  
⚙️ **Execução:**  
```bash
bundle exec rspec
```
---

## 🧩 Próximos Passos

O **MovieHub** foi desenvolvido com uma base sólida e modular, permitindo fácil expansão de funcionalidades.  
A seguir estão as próximas etapas planejadas, voltadas para **automação, performance e experiência do usuário**.

---

### Em Andamento

#### 📦 Importação em Massa (CSV + Sidekiq)

- Permitir que o usuário envie um arquivo `.csv` contendo vários filmes.
- Processar os registros em **background jobs** via **Sidekiq**, mantendo o app responsivo.
- Notificar o usuário por e-mail ao término da importação (com status e possíveis erros).
- A mesma camada de IA poderá ser reaproveitada para enriquecer automaticamente os filmes importados.

---

### 🔮 Planejamento Técnico

#### 📊 Painel Administrativo

- Criar um dashboard acessível apenas a administradores.
- Exibir estatísticas do sistema (número de filmes, usuários, comentários e traduções).
- Possibilidade de gerenciar categorias e monitorar jobs do Sidekiq.

#### ⚡ Otimização de Performance

- Aplicar **caching de consultas e fragmentos** (Rails Cache).
- Adicionar **índices em colunas de busca** (ex: título, diretor e ano).
- Implementar **paginação com eager loading** (`includes`) para reduzir queries N+1.

#### 💅 Experiência do Usuário

- Implementar **tema escuro (dark mode)** e personalização de layout.
- Adicionar **notificações em tempo real** para comentários e atualizações.
- Melhorar UX de upload de pôsteres com preview instantâneo e fallback.

---

### 🎯 Metas Futuras

- Integrar API externa de filmes (TMDB ou OMDb) como fonte alternativa.
- Criar endpoint público em JSON para fornecer dados do catálogo.
- Expandir suporte multilíngue para **espanhol e francês**.
- Adicionar sistema de **avaliações e notas** para cada filme.

> 💡 Todas as próximas features seguirão o mesmo padrão de **arquitetura limpa**, **testabilidade** e **internacionalização** já aplicados no projeto atual.

---

### 👨‍💻 Autor

**Arthur Aires**  
Desenvolvedor Backend • Estudante de Sistemas de Informação

Sou apaixonado por tecnologia, arquitetura de software e IA aplicada a soluções reais.  
Busco sempre unir **performance, clareza e boas práticas** em meus projetos — e o MovieHub é o reflexo dessa filosofia: um projeto feito para ser **escalável, didático e inteligente**.

---

### 📫 Contato

- 📧 **E-mail:** [arthuraires0@gmail.com](mailto:arthuaires0@gmail.com)
- 💼 **LinkedIn:** [linkedin.com/in/arthurair3s](https://www.linkedin.com/in/arthurair3s/)
- 🐙 **GitHub:** [github.com/arthurair3s](https://github.com/arthurair3s)
- 🌐 **Deploy:** [https://moviehub-49ta.onrender.com/](https://moviehub-49ta.onrender.com/)

---

> 🚀 Desenvolvido com propósito, escalabilidade e código limpo.  
> “Construa algo que resolva problemas, não apenas que funcione.”
