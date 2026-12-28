# frozen_string_literal: true

module Niso
  module Jats
    class Society < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "society"

        map_content to: :content
      end
    end
  end
end
