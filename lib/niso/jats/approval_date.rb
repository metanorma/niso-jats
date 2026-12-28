# frozen_string_literal: true

module Niso
  module Jats
    class ApprovalDate < Lutaml::Model::Serializable
      attribute :date_type, :string
      attribute :iso_8601_date, :string
      attribute :day, Day
      attribute :month, Month
      attribute :year, Year

      xml do
        element "approval-date"
        ordered

        map_attribute "date-type", to: :date_type
        map_attribute "iso-8601-date", to: :iso_8601_date
        map_element "day", to: :day
        map_element "month", to: :month
        map_element "year", to: :year
      end
    end
  end
end
