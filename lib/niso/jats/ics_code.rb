# frozen_string_literal: true

module Niso
  module Jats
    class IcsCode < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "ics-code"

        map_content to: :content
      end
    end
  end
end
