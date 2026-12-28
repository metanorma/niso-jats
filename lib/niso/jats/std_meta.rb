# frozen_string_literal: true

module Niso
  module Jats
    class StdMeta < Lutaml::Model::Serializable
      attribute :std_id, StdId, collection: true
      attribute :std_designation, StdDesignation, collection: true
      attribute :xplore_article_id, XploreArticleId, collection: true
      attribute :xplore_issue, XploreIssue, collection: true
      attribute :xplore_pub_id, XplorePubId, collection: true
      attribute :product_num, ProductNum, collection: true
      attribute :ics, Ics, collection: true
      attribute :std_title_group, StdTitleGroup
      attribute :contrib_group, ContribGroup, collection: true
      attribute :isbn, Isbn, collection: true
      attribute :publisher, Publisher
      attribute :std_sponsor, StdSponsor
      attribute :partner, Partner
      attribute :pub_date, PubDate, collection: true
      attribute :approval, Approval, collection: true
      attribute :reaffirm_date, ReaffirmDate, collection: true
      attribute :supplementary_material, SupplementaryMaterial, collection: true
      attribute :permissions, Permissions
      attribute :abstract, Abstract, collection: true
      attribute :kwd_group, KwdGroup, collection: true
      attribute :funding_group, FundingGroup, collection: true
      attribute :counts, Counts

      xml do
        element "std-meta"
        ordered

        map_element "std-id", to: :std_id
        map_element "std-designation", to: :std_designation
        map_element "xplore-article-id", to: :xplore_article_id
        map_element "xplore-issue", to: :xplore_issue
        map_element "xplore-pub-id", to: :xplore_pub_id
        map_element "product-num", to: :product_num
        map_element "ics", to: :ics
        map_element "std-title-group", to: :std_title_group
        map_element "contrib-group", to: :contrib_group
        map_element "isbn", to: :isbn
        map_element "publisher", to: :publisher
        map_element "std-sponsor", to: :std_sponsor
        map_element "partner", to: :partner
        map_element "pub-date", to: :pub_date
        map_element "approval", to: :approval
        map_element "reaffirm-date", to: :reaffirm_date
        map_element "supplementary-material", to: :supplementary_material
        map_element "permissions", to: :permissions
        map_element "abstract", to: :abstract
        map_element "kwd-group", to: :kwd_group
        map_element "funding-group", to: :funding_group
        map_element "counts", to: :counts
      end
    end
  end
end
