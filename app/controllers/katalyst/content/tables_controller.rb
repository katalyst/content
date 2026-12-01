# frozen_string_literal: true

module Katalyst
  module Content
    class TablesController < ItemsController
      def update
        item.attributes = item_params

        status = item.valid? ? :ok : :unprocessable_content

        respond_to do |format|
          format.turbo_stream { render :update, locals: { item_editor: }, status: }
        end
      end
      alias_method :create, :update

      private

      def item_editor
        editor.item_editor(item:)
      end
    end
  end
end
