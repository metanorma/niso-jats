# frozen_string_literal: true

module Niso
  module Jats
    class StdIntroTitle < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :inline_graphic, InlineGraphic, collection: true

      xml do
        element "std-intro-title"
        mixed_content

        map_content to: :content
        map_element "inline-graphic", to: :inline_graphic
      end
    end
  end
end
