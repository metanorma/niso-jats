# frozen_string_literal: true

module Niso
  module Jats
    class Ics < Lutaml::Model::Serializable
      attribute :ics_code, IcsCode, collection: true
      attribute :ics_desc, IcsDesc, collection: true

      xml do
        element "ics"
        ordered

        map_element "ics-code", to: :ics_code
        map_element "ics-desc", to: :ics_desc
      end
    end
  end
end
