# frozen_string_literal: true

module Niso
  module Jats
    class ReaffirmDate < Lutaml::Model::Serializable
      attribute :iso_8601_date, :string
      attribute :day, Day
      attribute :month, Month
      attribute :year, Year

      xml do
        element "reaffirm-date"
        ordered

        map_attribute "iso-8601-date", to: :iso_8601_date
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
      end
    end
  end
end
