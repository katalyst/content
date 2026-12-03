# frozen_string_literal: true

class PagesController < ApplicationController
  include PageRequest

  helper Katalyst::Content::FrontendHelper

  before_action :set_version

  attr_reader :version

  def show
    respond_to do |format|
      format.html { render locals: { page:, version: } }
    end
  end

  def preview
    raise ActiveRecord::RecordNotFound unless admin_signed_in?

    return redirect_to(action: :show, status: :see_other) if page.state == "published"

    respond_to do |format|
      format.html { render :show, locals: { page:, version: } }
    end
  end

  private

  def set_version
    @version = action_name == "preview" ? page.draft_version : page.published_version
  end
end
