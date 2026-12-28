# frozen_string_literal: true

module Niso
  module Jats
    class StdMainTitle < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "std-main-title"

        map_content to: :content
      end
    end
  end
end
