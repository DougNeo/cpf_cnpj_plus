# frozen_string_literal: true

RSpec.describe CpfCnpjPlus::Validator::Cnpj do
  describe ".valid?" do
    it "returns true for a valid CNPJ" do
      expect(described_class.valid?("12.345.678/0001-95")).to be true
    end

    it "returns false for an invalid CNPJ" do
      expect(described_class.valid?("12.345.678/0001-96")).to be false
    end

    it "returns false for a CNPJ with incorrect length" do
      expect(described_class.valid?("12345678")).to be false
    end

    it "returns false for a CNPJ with all digits the same" do
      expect(described_class.valid?("11.111.111/1111-11")).to be false
    end

    it "returns true for a valid CNPJ alphanumeric" do
      expect(described_class.valid?("12ABC34501DE35")).to be true
    end

    it "returns true for a valid CNPJ alphanumeric with lowercase input" do
      expect(described_class.valid?("12abc34501de35")).to be true
    end

    it "returns false for a CNPJ alphanumeric with all base characters the same letter" do
      expect(described_class.valid?("AAAAAAAAAAAA45")).to be false
    end

    it "returns false when the check digits contain a letter" do
      expect(described_class.valid?("12ABC34501DEA5")).to be false
    end

    it "returns false for an empty string" do
      expect(described_class.valid?("")).to be false
    end

    it "returns false for nil" do
      expect(described_class.valid?(nil)).to be false
    end
  end

  describe ".alphanumeric?" do
    it "returns true for a valid alphanumeric CNPJ" do
      expect(described_class.alphanumeric?("12ABC34501DE35")).to be true
    end

    it "returns false for a valid numeric-only CNPJ" do
      expect(described_class.alphanumeric?("12.345.678/0001-95")).to be false
    end

    it "returns false for an invalid CNPJ even if it contains letters" do
      expect(described_class.alphanumeric?("12ABC34501DE99")).to be false
    end
  end
end
