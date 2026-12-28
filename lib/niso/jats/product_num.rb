# frozen_string_literal: true

module Niso
  module Jats
    class ProductNum < Lutaml::Model::Serializable
      attribute :content, :string
      attribute :publication_format, :string

      xml do
        element "product-num"

        map_content to: :content
        map_attribute "publication-format", to: :publication_format
      end
    end
  end
end
