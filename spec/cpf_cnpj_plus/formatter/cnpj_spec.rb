# frozen_string_literal: true

RSpec.describe CpfCnpjPlus::Formatter::Cnpj do
  describe ".format" do
    it "formats a raw numeric CNPJ string" do
      expect(described_class.format("12345678000195")).to eq("12.345.678/0001-95")
    end

    it "formats a numeric CNPJ that already has punctuation" do
      expect(described_class.format("12.345.678/0001-95")).to eq("12.345.678/0001-95")
    end

    it "formats a raw alphanumeric CNPJ string" do
      expect(described_class.format("12ABC34501DE35")).to eq("12.ABC.345/01DE-35")
    end

    it "formats an alphanumeric CNPJ that already has punctuation" do
      expect(described_class.format("12.ABC.345/01DE-35")).to eq("12.ABC.345/01DE-35")
    end

    it "normalizes lowercase input to uppercase" do
      expect(described_class.format("12abc34501de35")).to eq("12.ABC.345/01DE-35")
    end

    it "returns nil for a CNPJ with incorrect length" do
      expect(described_class.format("1234567800019")).to be_nil
    end

    it "returns nil for an empty string" do
      expect(described_class.format("")).to be_nil
    end

    it "returns nil for nil" do
      expect(described_class.format(nil)).to be_nil
    end

    it "formats a CNPJ with wrong check digits when strict is not set" do
      expect(described_class.format("12345678000199")).to eq("12.345.678/0001-99")
    end

    it "returns nil for a CNPJ with wrong check digits when strict: true" do
      expect(described_class.format("12345678000199", strict: true)).to be_nil
    end

    it "returns nil for letters in the check-digit slot when strict: true" do
      expect(described_class.format("1234567800ABCD", strict: true)).to be_nil
    end

    it "still formats a valid CNPJ when strict: true" do
      expect(described_class.format("12ABC34501DE35", strict: true)).to eq("12.ABC.345/01DE-35")
    end
  end
end
