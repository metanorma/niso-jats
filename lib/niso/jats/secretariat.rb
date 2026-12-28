# frozen_string_literal: true

module Niso
  module Jats
    class Secretariat < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "secretariat"

        map_content to: :content
      end
    end
  end
end
