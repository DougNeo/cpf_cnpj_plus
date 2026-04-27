# frozen_string_literal: true

RSpec.describe CpfCnpjPlus do
  describe "version" do
    it "has a version number" do
      expect(CpfCnpjPlus::VERSION).not_to be nil
    end
  end

  # --- CPF ---
  describe ".valid_cpf?" do
    it "returns true for a valid CPF" do
      expect(described_class.valid_cpf?("103.212.557-80")).to be true
    end

    it "returns false for an invalid CPF" do
      expect(described_class.valid_cpf?("103.212.557-85")).to be false
    end
  end

  describe ".format_cpf" do
    it "formats a valid CPF" do
      expect(described_class.format_cpf("10321255780")).to eq("103.212.557-80")
    end

    it "returns nil for an invalid CPF" do
      expect(described_class.format_cpf("123")).to be_nil
    end
  end

  describe ".generate_cpf" do
    it "generates a valid CPF" do
      cpf = described_class.generate_cpf
      expect(described_class.valid_cpf?(cpf)).to be true
    end
  end

  # --- CNPJ ---
  describe ".valid_cnpj?" do
    it "returns true for a valid numeric CNPJ" do
      expect(described_class.valid_cnpj?("12.345.678/0001-95")).to be true
    end

    it "returns true for a valid alphanumeric CNPJ" do
      expect(described_class.valid_cnpj?("12ABC34501DE35")).to be true
    end

    it "returns false for an invalid CNPJ" do
      expect(described_class.valid_cnpj?("12.345.678/0001-96")).to be false
    end
  end

  describe ".format_cnpj" do
    it "formats a numeric CNPJ" do
      expect(described_class.format_cnpj("12345678000195")).to eq("12.345.678/0001-95")
    end

    it "formats an alphanumeric CNPJ" do
      expect(described_class.format_cnpj("12ABC34501DE35")).to eq("12.ABC.345/01DE-35")
    end

    it "returns nil for an invalid CNPJ" do
      expect(described_class.format_cnpj("123")).to be_nil
    end
  end

  describe ".generate_cnpj" do
    it "generates a valid numeric CNPJ by default" do
      cnpj = described_class.generate_cnpj
      expect(described_class.valid_cnpj?(cnpj)).to be true
    end

    it "generates a valid alphanumeric CNPJ when requested" do
      cnpj = described_class.generate_cnpj(alphanumeric: true)
      expect(described_class.valid_cnpj?(cnpj)).to be true
      expect(cnpj[0..11]).to match(/[A-Z]/)
    end
  end
end
