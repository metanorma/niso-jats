# frozen_string_literal: true

module Niso
  module Jats
    class StdDesignation < Lutaml::Model::Serializable
      attribute :content, :string
      attribute :content_type, :string

      xml do
        element "std-designation"

        map_content to: :content
        map_attribute "content-type", to: :content_type
      end
    end
  end
end
