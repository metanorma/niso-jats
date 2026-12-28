# frozen_string_literal: true

module Niso
  module Jats
    class Approval < Lutaml::Model::Serializable
      attribute :approval_date, ApprovalDate, collection: true
      attribute :stds_body, StdsBody, collection: true

      xml do
        element "approval"
        ordered

        map_element "approval-date", to: :approval_date
        map_element "stds-body", to: :stds_body
      end
    end
  end
end
