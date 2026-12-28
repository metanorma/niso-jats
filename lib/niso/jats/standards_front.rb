# frozen_string_literal: true

module Niso
  module Jats
    class StandardsFront < Lutaml::Model::Serializable
      attribute :id, :string
      attribute :std_meta, StdMeta
      attribute :notes, Notes, collection: true
      attribute :sec, Sec, collection: true
      attribute :ack, Ack, collection: true

      xml do
        element "front"
        ordered

        map_attribute "id", to: :id
        map_element "std-meta", to: :std_meta
        map_element "notes", to: :notes
        map_element "sec", to: :sec
        map_element "ack", to: :ack
      end
    end
  end
end
