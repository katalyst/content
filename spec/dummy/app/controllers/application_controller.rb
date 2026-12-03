# frozen_string_literal: true

class ApplicationController < ActionController::Base
  # Test stub, not authentication. The dummy app has no admin users, so every
  # visitor counts as a signed-in admin; specs send this header to act as a
  # signed-out visitor. Applications provide their own `admin_signed_in?`
  # (e.g. Koi::Controller::HasAdminUsers).
  def admin_signed_in? = request.headers["Anonymous"].blank?
end
