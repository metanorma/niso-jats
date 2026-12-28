# frozen_string_literal: true

module Niso
  module Jats
    class IcsDesc < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "ics-desc"

        map_content to: :content
      end
    end
  end
end
