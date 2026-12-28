# frozen_string_literal: true

module Niso
  module Jats
    class StandardsDocument < Lutaml::Model::Serializable
      attribute :article_status, :string
      attribute :content_type, :string
      attribute :dtd_version, :string
      attribute :open_access, :string
      attribute :revision, :string
      attribute :std_status, :string
      attribute :lang, :xml_lang
      attribute :front, StandardsFront
      attribute :body, Body
      attribute :back, Back

      xml do
        element "standards-document"
        ordered
        namespace_scope [
          ::Niso::Jats::Namespaces::Mathml,
          ::Niso::Jats::Namespaces::Oasis,
          ::Niso::Jats::Namespaces::Xlink,
          ::Niso::Jats::Namespaces::Xsi,
        ]

        map_attribute "article-status", to: :article_status
        map_attribute "content-type", to: :content_type
        map_attribute "dtd-version", to: :dtd_version
        map_attribute "open-access", to: :open_access
        map_attribute "revision", to: :revision
        map_attribute "std-status", to: :std_status
        map_attribute "lang", to: :lang
        map_element "front", to: :front
        map_element "body", to: :body
        map_element "back", to: :back
      end
    end
  end
end
