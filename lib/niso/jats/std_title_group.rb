# frozen_string_literal: true

module Niso
  module Jats
    class StdTitleGroup < Lutaml::Model::Serializable
      attribute :std_intro_title, StdIntroTitle
      attribute :std_main_title, StdMainTitle
      attribute :std_full_title, StdFullTitle
      attribute :alt_title, AltTitle, collection: true

      xml do
        element "std-title-group"
        ordered

        map_element "std-intro-title", to: :std_intro_title
        map_element "std-main-title", to: :std_main_title
        map_element "std-full-title", to: :std_full_title
        map_element "alt-title", to: :alt_title
      end
    end
  end
end
