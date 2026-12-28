# frozen_string_literal: true

RSpec.shared_examples "a standards document serializer" do
  it "re-parses to an equivalent model" do
    parsed = described_class.from_xml(fixture.read)
    serialized = parsed.to_xml(declaration: true, encoding: "utf-8", indent: 0)
    reparsed = described_class.from_xml(serialized)

    # Serialization drops empty attribute values (e.g. content-type="");
    # every residual model difference is an empty string <-> nil value.
    differences = reparsed.diff(parsed)
    expect(differences).to all(satisfy { |d|
      [d[:left], d[:right]].all? { |v| v.to_s.strip.empty? }
    })
  end

  it "serializes the re-parsed model identically" do
    parsed = described_class.from_xml(fixture.read)
    serialized = parsed.to_xml(declaration: true, encoding: "utf-8", indent: 0)
    reparsed = described_class.from_xml(serialized)

    expect(reparsed.to_xml(declaration: true, encoding: "utf-8", indent: 0))
      .to eq(serialized)
  end
end
