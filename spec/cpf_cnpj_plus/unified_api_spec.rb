# frozen_string_literal: true

RSpec.describe CpfCnpjPlus do
  describe ".valid?" do
    it "detects and validates a CPF" do
      expect(described_class.valid?("103.212.557-80")).to be true
      expect(described_class.valid?("103.212.557-85")).to be false
    end

    it "detects and validates a CNPJ" do
      expect(described_class.valid?("12.345.678/0001-95")).to be true
      expect(described_class.valid?("12ABC34501DE35")).to be true
      expect(described_class.valid?("12.345.678/0001-96")).to be false
    end

    it "returns false when the document length matches neither CPF nor CNPJ" do
      expect(described_class.valid?("123")).to be false
    end
  end

  describe ".format" do
    it "detects and formats a CPF" do
      expect(described_class.format("10321255780")).to eq("103.212.557-80")
    end

    it "detects and formats a CNPJ" do
      expect(described_class.format("12345678000195")).to eq("12.345.678/0001-95")
    end

    it "returns nil when the document length matches neither CPF nor CNPJ" do
      expect(described_class.format("123")).to be_nil
    end

    it "returns nil for an invalid document when strict: true" do
      expect(described_class.format("10321255785", strict: true)).to be_nil
    end
  end

  describe ".generate" do
    it "generates a valid CPF for type: :cpf" do
      expect(described_class.valid_cpf?(described_class.generate(:cpf))).to be true
    end

    it "generates a valid CNPJ for type: :cnpj" do
      expect(described_class.valid_cnpj?(described_class.generate(:cnpj))).to be true
    end

    it "generates a valid alphanumeric CNPJ for type: :cnpj with alphanumeric: true" do
      cnpj = described_class.generate(:cnpj, alphanumeric: true)
      expect(described_class.valid_cnpj?(cnpj)).to be true
      expect(cnpj[0..11]).to match(/[A-Z]/)
    end

    it "raises ArgumentError for an unknown type" do
      expect { described_class.generate(:rg) }.to raise_error(ArgumentError)
    end
  end

  describe ".alphanumeric_cnpj?" do
    it "returns true for a valid alphanumeric CNPJ" do
      expect(described_class.alphanumeric_cnpj?("12ABC34501DE35")).to be true
    end

    it "returns false for a valid numeric-only CNPJ" do
      expect(described_class.alphanumeric_cnpj?("12.345.678/0001-95")).to be false
    end
  end
end
