# frozen_string_literal: true

require "spec_helper"
require "open3"
require "rbconfig"

# Ractor contract (niso-jats#47): metanorma compiles documents in non-main
# Ractors, so the public API has to run there.
#
# Every example runs in a child Ruby process: once a process has spawned a
# Ractor, later examples in it can fail on lazy class-level state, so the
# suite process never creates one.
RSpec.describe "Ractor conformance" do # rubocop:disable RSpec/DescribeClass
  # Runs the block inside Ractor.new in a fresh process and returns its
  # printed result. Ractor#take became Ractor#value in Ruby 4.0.
  def in_child_ractor(args, body)
    script = +"require \"niso/jats\"\n"
    script << "ractor = Ractor.new(#{args.inspect}) { |*a| #{body} }\n"
    script << "print(RUBY_VERSION.start_with?('3.') ? " \
              "ractor.take : ractor.value)\n"

    out, err, status = Open3.capture3(RbConfig.ruby, "-Ilib", "-e", script)
    raise "#{err}#{out}" unless status.success?

    out
  end

  it "parses an article in a non-main Ractor" do
    result = in_child_ractor(
      "spec/fixtures/metrologia/met_52_1_155.xml",
      "article = Niso::Jats::Article.from_xml(File.read(a[0])); " \
      "[article.journal_title, article.doi, article.contributors.size, " \
      "article.pub_dates, article.locality].inspect",
    )

    expect(result).to eq(
      '["Metrologia", "10.1088/0026-1394/52/1/155", 5, ' \
      '["2015-02-01", "2015-01-30"], ' \
      '[["volume", "52"], ["issue", "1"], ["page", "155", "162"]]]',
    )
  end

  it "round-trips an article in a non-main Ractor" do
    path = "spec/fixtures/metrologia/met_52_1_155.xml"
    result = in_child_ractor(
      path,
      "Niso::Jats::Article.from_xml(File.read(a[0]))" \
      ".to_xml(declaration: true, encoding: \"utf-8\")",
    )

    expect(result).to be_xml_equivalent_to(File.read(path),
                                           preprocessing: :c14n)
  end
end
