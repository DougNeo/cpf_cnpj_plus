# frozen_string_literal: true

RSpec.describe CpfCnpjPlus::Formatter::Cpf do
  describe ".format" do
    it "formats a raw CPF string" do
      expect(described_class.format("10321255780")).to eq("103.212.557-80")
    end

    it "formats a CPF that already has punctuation" do
      expect(described_class.format("103.212.557-80")).to eq("103.212.557-80")
    end

    it "returns nil for a CPF with incorrect length" do
      expect(described_class.format("12345678")).to be_nil
    end

    it "returns nil for an empty string" do
      expect(described_class.format("")).to be_nil
    end

    it "returns nil for nil" do
      expect(described_class.format(nil)).to be_nil
    end

    it "formats a CPF with wrong check digits when strict is not set" do
      expect(described_class.format("10321255785")).to eq("103.212.557-85")
    end

    it "returns nil for a CPF with wrong check digits when strict: true" do
      expect(described_class.format("10321255785", strict: true)).to be_nil
    end

    it "still formats a valid CPF when strict: true" do
      expect(described_class.format("10321255780", strict: true)).to eq("103.212.557-80")
    end
  end
end
