# frozen_string_literal: true

module Niso
  module Jats
    class StdFullTitle < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "std-full-title"

        map_content to: :content
      end
    end
  end
end
