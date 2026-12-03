# frozen_string_literal: true

# Request plumbing for public page routes.
#
# Keeps route matching (does a page exist for this slug?) separate from
# authorisation (can this visitor see it?). The constraint loads the page
# and stashes it on the Rack request; the controller decides visibility.
#
# See docs/developers/routing-and-previews.md.
module PageRequest
  PAGE_HEADER = "katalyst.matched.page"

  def page
    request.get_header(PAGE_HEADER)
  end

  def page=(page)
    request.set_header(PAGE_HEADER, page)
  end

  def slug
    request.params[:slug]
  end

  class Constraints
    include PageRequest

    def self.matches?(request) = new(request).match?

    attr_reader :request

    def initialize(request)
      @request = request
    end

    # Implement constraints API. Routing only — no authorisation.
    # Rails routes HEAD requests to GET routes, but constraints see the
    # original verb, so HEAD must be allowed explicitly.
    def match?
      if (request.get? || request.head?) && slug.present? && (self.page = Page.find_by(slug:)).present?
        page.published? || request.params[:action] == "preview"
      end
    end
  end
end
