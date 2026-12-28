# frozen_string_literal: true

module Niso
  module Jats
    class StdId < Lutaml::Model::Serializable
      attribute :content, :string
      attribute :std_id_type, :string

      xml do
        element "std-id"

        map_content to: :content
        map_attribute "std-id-type", to: :std_id_type
      end
    end
  end
end
