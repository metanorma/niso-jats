# frozen_string_literal: true

module Niso
  module Jats
    class Committee < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "committee"

        map_content to: :content
      end
    end
  end
end
