# frozen_string_literal: true

require "rails_helper"

RSpec.describe PagesController do
  describe "GET /:slug" do
    def action(slug: create(:page, :published).slug)
      get page_path(slug)
    end

    it "renders a published page" do
      action
      expect(response).to have_http_status(:ok).and(have_rendered("pages/show"))
    end

    it "returns not found for an unpublished page" do
      action(slug: create(:page, :unpublished).slug)
      expect(response).to have_http_status(:not_found)
    end

    it "returns not found for an unknown slug" do
      action(slug: "no-such-page")
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "HEAD /:slug" do
    def action(slug: create(:page, :published).slug)
      head page_path(slug)
    end

    it "answers for a published page" do
      action
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /:slug/preview" do
    def action(slug: create(:page, :draft).slug, admin: true)
      headers = admin ? {} : { "Anonymous" => "1" }
      get preview_page_path(slug), headers:
    end

    it "renders the draft for a signed-in admin" do
      action
      expect(response).to have_http_status(:ok).and(have_rendered("pages/show"))
    end

    it "returns not found to a visitor who is not signed in" do
      action(admin: false)
      expect(response).to have_http_status(:not_found)
    end

    it "redirects to the published page when there are no draft changes" do
      slug = create(:page, :published).slug
      action(slug:)
      expect(response).to have_http_status(:see_other).and(redirect_to(page_path(slug)))
    end
  end
end
