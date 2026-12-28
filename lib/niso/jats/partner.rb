# frozen_string_literal: true

module Niso
  module Jats
    class Partner < Lutaml::Model::Serializable
      attribute :secretariat, Secretariat, collection: true

      xml do
        element "partner"
        ordered

        map_element "secretariat", to: :secretariat
      end
    end
  end
end
