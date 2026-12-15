# frozen_string_literal: true

RSpec.describe CpfCnpjPlus do
  describe ".mask_cpf" do
    it "hides the first 3 digits and the check digits" do
      expect(described_class.mask_cpf("10321255780")).to eq("***.212.557-**")
      expect(described_class.mask_cpf("103.212.557-80")).to eq("***.212.557-**")
    end

    it "returns nil for a CPF with incorrect length" do
      expect(described_class.mask_cpf("12345678")).to be_nil
      expect(described_class.mask_cpf(nil)).to be_nil
    end

    it "masks a CPF with wrong check digits unless strict: true" do
      expect(described_class.mask_cpf("10321255785")).to eq("***.212.557-**")
      expect(described_class.mask_cpf("10321255785", strict: true)).to be_nil
      expect(described_class.mask_cpf("10321255780", strict: true)).to eq("***.212.557-**")
    end
  end

  describe ".mask_cnpj" do
    it "hides the first 2 characters and the check digits" do
      expect(described_class.mask_cnpj("12345678000195")).to eq("**.345.678/0001-**")
      expect(described_class.mask_cnpj("12.ABC.345/01DE-35")).to eq("**.ABC.345/01DE-**")
    end

    it "returns nil for a CNPJ with incorrect length" do
      expect(described_class.mask_cnpj("123")).to be_nil
    end

    it "masks a CNPJ with wrong check digits unless strict: true" do
      expect(described_class.mask_cnpj("12345678000196")).to eq("**.345.678/0001-**")
      expect(described_class.mask_cnpj("12345678000196", strict: true)).to be_nil
    end
  end

  describe ".mask" do
    it "detects and masks a CPF or a CNPJ" do
      expect(described_class.mask("103.212.557-80")).to eq("***.212.557-**")
      expect(described_class.mask("12.345.678/0001-95")).to eq("**.345.678/0001-**")
    end

    it "returns nil when the document length matches neither CPF nor CNPJ" do
      expect(described_class.mask("123")).to be_nil
    end

    it "passes strict: through" do
      expect(described_class.mask("10321255785", strict: true)).to be_nil
    end
  end
end
