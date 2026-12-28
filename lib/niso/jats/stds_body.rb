# frozen_string_literal: true

module Niso
  module Jats
    class StdsBody < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "stds-body"

        map_content to: :content
      end
    end
  end
end
