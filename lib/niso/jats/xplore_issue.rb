# frozen_string_literal: true

module Niso
  module Jats
    class XploreIssue < Lutaml::Model::Serializable
      attribute :content, :string

      xml do
        element "xplore-issue"

        map_content to: :content
      end
    end
  end
end
