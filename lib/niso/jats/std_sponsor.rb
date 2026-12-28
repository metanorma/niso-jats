# frozen_string_literal: true

module Niso
  module Jats
    class StdSponsor < Lutaml::Model::Serializable
      attribute :content, :string, collection: true
      attribute :committee, Committee, collection: true
      attribute :society, Society, collection: true

      xml do
        element "std-sponsor"
        mixed_content

        map_content to: :content
        map_element "committee", to: :committee
        map_element "society", to: :society
      end
    end
  end
end
