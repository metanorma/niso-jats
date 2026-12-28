# frozen_string_literal: true

RSpec.describe Niso::Jats::StandardsDocument do
  fixture_facts = {
    "ieee_jats/master-1-standard.xml" => {
      root: {
        article_status: "active",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "yes",
        std_status: "active",
      },
      designations: [
        ["full", "IEEE Std 1127-2013"],
        ["full-tm", "IEEE Std 1127™-2013"],
        ["std-num", "1127-2013"],
        ["std-num-tm", "1127™-2013"],
        ["norm", ""],
      ],
      product_nums: [["online", "STD98512"], ["print", "STDPD98512"]],
      isbns: [
        ["online", "ISBN-13", "978-0-7381-8880-5"],
        ["print", "ISBN-13", "978-0-7381-8881-2"],
      ],
      contrib_groups: [
        [nil, 1],
        ["Community Acceptance Working Group", 13],
        ["individual balloting committee", 68],
        ["IEEE-SA Standards Board", 26],
        ["IEEE-SA Standards Board Liaisons", 4],
      ],
    },
    "ieee_jats/master-2-standards-distribution.xml" => {
      root: {
        article_status: "active",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "no",
        std_status: "active",
        open_access: "no",
        lang: "eng",
      },
      designations: [
        ["full", "IEEE Std 1636.1-2007"],
        ["full-tm", "IEEE Std 1636.1™-2007"],
        ["std-num", "1636.1-2007"],
        ["std-num-tm", "1636.1™-2007"],
      ],
      product_nums: [["online", "STD 98107"], ["print", "STDPD 98107"]],
      isbns: [
        ["online", "ISBN-13", "978-0-7381-8162-2"],
        ["print", "ISBN-13", "978-0-7381-8163-9"],
      ],
      contrib_groups: [
        [nil, 1],
        ["Diagnostic and Maintenance Control subcommittee", 44],
        ["individual balloting committee", 69],
        ["IEEE-SA Standards Board", 27],
        ["IEEE-SA Standards Board Liaisons", 4],
      ],
    },
    "ieee_jats/2830-2021.xml" => {
      root: {
        article_status: "active",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "yes",
        std_status: "active",
      },
      designations: [
        ["full", "IEEE Std 2830-2021"],
        ["std-num", "2830-2021"],
        ["std-num-tm", "2830™-2021"],
        ["norm", ""],
        ["full-tm", "IEEE Std 2830™-2021"],
      ],
      product_nums: [["online", "STD24807"], ["print", "STDPD24807"]],
      isbns: [
        ["online", "ISBN-13", "978-1-5044-7724-6"],
        ["print", "ISBN-13", "978-1-5044-7725-3"],
      ],
      contrib_groups: [
        ["Working Group", 19],
        ["Working Group", 27],
        ["", 17],
        ["", 26],
      ],
    },
    "ieee_jats/metanorma/1127.document.ieee.xml" => {
      root: {
        article_status: "inactive",
        content_type: "guide",
        dtd_version: "1.7",
        revision: "yes",
        std_status: "active",
      },
      designations: [
        ["full", "IEEE Std 1127-2014"],
        ["full-tm", "IEEE Std 1127™-2014"],
        ["std-num", "1127-2014"],
        ["std-num-tm", "1127™-2014"],
        ["norm", ""],
      ],
      product_nums: [["online", "STD98512"], ["print", "STDPD98512"]],
      isbns: [
        ["online", "ISBN-13", "978-0-7381-8880-5"],
        ["print", "ISBN-13", "978-0-7381-8881-2"],
      ],
      contrib_groups: [
        ["Working Group", 13],
        ["Balloting Group", 67],
        ["Standards Board", 30],
        ["Standards Board", 3],
        ["Standards Board", 2],
        ["Standards Board", 1],
        ["Standards Board", 0],
      ],
    },
    "ieee_jats/metanorma/1636.1.document.ieee.xml" => {
      root: {
        article_status: "inactive",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "no",
        std_status: "active",
      },
      designations: [
        ["full", "IEEE Std 1636-2013"],
        ["full-tm", "IEEE Std 1636™-2013"],
        ["std-num", "1636-2013"],
        ["std-num-tm", "1636™-2013"],
        ["norm", ""],
      ],
      product_nums: [["online", "STD 98107"], ["print", "STDPD 98107"]],
      isbns: [
        ["online", "ISBN-13", "978-0-7381-8162-2"],
        ["print", "ISBN-13", "978-0-7381-8163-9"],
      ],
      contrib_groups: [
        ["Working Group", 44],
        ["Balloting Group", 69],
        ["Standards Board", 31],
        ["Standards Board", 3],
        ["Standards Board", 2],
        ["Standards Board", 1],
        ["Standards Board", 0],
      ],
    },
    "ieee_jats/metanorma/2830.document.ieee.xml" => {
      root: {
        article_status: "inactive",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "no",
        std_status: "active",
      },
      designations: [
        ["full", "IEEE Std 2830-2021"],
        ["full-tm", "IEEE Std 2830™-2021"],
        ["std-num", "2830-2021"],
        ["std-num-tm", "2830™-2021"],
        ["norm", ""],
      ],
      product_nums: [["online", "STD24807"], ["print", "STDPD24807"]],
      isbns: [
        ["online", "ISBN-13", "978-1-5044-7724-6"],
        ["print", "ISBN-13", "978-1-5044-7725-3"],
      ],
      contrib_groups: [
        ["Working Group", 19],
        ["Working Group", 27],
        ["Balloting Group", 17],
        ["Standards Board", 26],
      ],
    },
    "ieee_jats/metanorma/p2830_d1.document.ieee.xml" => {
      root: {
        article_status: "active",
        content_type: "standard",
        dtd_version: "1.7",
        revision: "no",
        std_status: "unapproved-draft",
      },
      designations: [
        ["full", "IEEE Draft Std 2830-2021/D1"],
        ["full-tm", "IEEE Draft Std 2830-2021/D1"],
        ["std-num", "2830-2021/D1"],
        ["std-num-tm", "2830-2021/D1"],
        ["norm", ""],
      ],
      product_nums: [["online", "STDXXXXX"], ["print", "STDPDXXXXX"]],
      isbns: [
        ["online", "ISBN-13", "978-0-XXXX-XXXX-X"],
        ["print", "ISBN-13", "978-0-XXXX-XXXX-X"],
      ],
      contrib_groups: [
        ["Working Group", 45],
        ["Balloting Group", 17],
        ["Standards Board", 26],
      ],
    },
  }.freeze

  fixture_facts.each do |fixture_path, facts|
    describe fixture_path do
      subject(:document) do
        described_class.from_xml(file_fixture(fixture_path).read)
      end

      let(:fixture) { file_fixture(fixture_path) }
      let(:std_meta) { document.front.std_meta }

      it "parses the root attributes" do
        expect(document).to have_attributes(facts[:root])
      end

      it "parses std-designation values" do
        designations = std_meta.std_designation
          .map { |d| [d.content_type, d.content] }
        expect(designations).to eq(facts[:designations])
      end

      it "parses product numbers" do
        product_nums = std_meta.product_num
          .map { |p| [p.publication_format, p.content] }
        expect(product_nums).to eq(facts[:product_nums])
      end

      it "parses ISBN values" do
        isbns = std_meta.isbn
          .map { |i| [i.publication_format, i.specific_use, i.content] }
        expect(isbns).to eq(facts[:isbns])
      end

      it "parses contrib-group content types and counts" do
        groups = std_meta.contrib_group
          .map { |g| [g.content_type, g.contrib.size] }
        expect(groups).to eq(facts[:contrib_groups])
      end

      it_behaves_like "a standards document serializer"
    end
  end

  describe "IEEE front matter in the 1636.1 reference" do
    subject(:std_meta) do
      document = described_class.from_xml(file_fixture(fixture_path).read)
      document.front.std_meta
    end

    let(:fixture_path) do
      "ieee_jats/master-2-standards-distribution.xml"
    end

    it "parses the std-id DOI" do
      expect(std_meta.std_id.map { |id| [id.std_id_type, id.content] })
        .to eq([["doi", "10.1109/IEEESTD.2008.6457401"]])
    end

    it "parses the std-title-group" do
      group = std_meta.std_title_group
      expect(group.std_main_title.content)
        .to start_with("IEEE Standard for Software Interface")
      expect(group.std_full_title.content)
        .to start_with("IEEE Standard for Software Interface")
    end

    it "parses the std-sponsor committee" do
      expect(std_meta.std_sponsor.committee.map(&:content)).to eq(
        ["IEEE Standards Coordinating Committee on Test and Diagnosis for " \
         "Electronic Systems (SCC20)"],
      )
    end

    it "parses the approval date and standards body" do
      approval = std_meta.approval.first
      expect(approval.approval_date.first.iso_8601_date).to eq("2007-09-27")
      expect(approval.stds_body.first.content).to eq("IEEE-SA Standards Board")
    end

    it "parses counts" do
      expect(std_meta.counts.page_count.count).to eq("64")
    end
  end

  describe "IEEE front matter in the 2830 reference" do
    subject(:std_meta) do
      described_class
        .from_xml(file_fixture("ieee_jats/2830-2021.xml").read)
        .front.std_meta
    end

    it "parses the std-sponsor committee and society" do
      sponsor = std_meta.std_sponsor
      expect(sponsor.committee.map(&:content))
        .to eq(["Standards Activities Board"])
      expect(sponsor.society.map(&:content)).to eq(["IEEE Computer Society"])
    end

    it "parses the xplore article id" do
      expect(std_meta.xplore_article_id.map(&:content)).to eq([""])
    end
  end

  describe "IEEE front matter in the 1127 reference" do
    subject(:std_meta) do
      described_class
        .from_xml(file_fixture("ieee_jats/master-1-standard.xml").read)
        .front.std_meta
    end

    it "parses the xplore article id" do
      expect(std_meta.xplore_article_id.map(&:content)).to eq(["6457401"])
    end

    it "parses the std-sponsor committee" do
      expect(std_meta.std_sponsor.committee.map(&:content).first)
        .to include("Substations Committee")
    end

    it "parses ics codes" do
      expect(std_meta.ics.first.ics_code.map(&:content)).to eq(["35.040"])
    end
  end
end
