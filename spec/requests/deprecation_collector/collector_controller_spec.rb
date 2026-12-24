# frozen_string_literal: true

RSpec.describe DeprecationCollector::CollectorController do
  before { SiteSetting.deprecation_collector_enabled = true }

  it "counts reported deprecations" do
    DeprecationCollector.expects(:add_to_counter).with("_other_discourse", 1)

    post "/deprecation-collector/log", params: { data: { "discourse.fake" => 3 }.to_json }

    expect(response.status).to eq(200)
  end

  ["1e999", "null", '"text"', "[[1, 2]]", ["1"]].each do |data|
    it "rejects #{data.inspect}" do
      DeprecationCollector.expects(:add_to_counter).never

      post "/deprecation-collector/log", params: { data: }

      expect(response.status).to eq(400)
    end
  end
end
