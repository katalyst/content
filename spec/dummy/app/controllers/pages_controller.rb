# frozen_string_literal: true

class PagesController < ApplicationController
  helper Katalyst::Content::FrontendHelper

  before_action :set_page
  before_action :set_version

  attr_reader :page, :version

  def show
    respond_to do |format|
      format.html { render locals: { page:, version: } }
    end
  end

  def preview
    respond_to do |format|
      format.html { render :show, locals: { page:, version: } }
    end
  end

  private

  def set_page
    @page = Page.find_by!(slug: params.expect(:slug))
  end

  def set_version
    @version = action_name == "preview" ? page.draft_version : page.published_version
  end
end
