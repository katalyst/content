# frozen_string_literal: true

Rails.application.routes.draw do
  mount Katalyst::Content::Engine, at: "content"

  resources :home, only: %i[index show]

  namespace :admin do
    resources :pages
  end

  constraints PageRequest::Constraints do
    resources :pages, path: "", only: %i[show], param: :slug, constraints: { format: :html } do
      get :preview, on: :member
    end
  end

  resolve("Page") { |page, options| [:page, { slug: page.slug, **options }] }

  root to: "home#index"
end
