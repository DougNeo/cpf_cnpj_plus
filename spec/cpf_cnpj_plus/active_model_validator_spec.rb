# frozen_string_literal: true

require "active_model"
require "cpf_cnpj_plus/active_model_validator"

class CpfCnpjValidatorDummy
  include ActiveModel::Model

  attr_accessor :documento, :cpf, :cnpj, :cnpj_opcional, :cpf_opcional

  validates :documento, cpf_cnpj: true
  validates :cpf, cpf_cnpj: { type: :cpf }
  validates :cnpj, cpf_cnpj: { type: :cnpj }
  validates :cnpj_opcional, cpf_cnpj: { type: :cnpj }, allow_blank: true
  validates :cpf_opcional, cpf_cnpj: { type: :cpf }, allow_nil: true
end

class CpfCnpjValidatorInvalidTypeDummy
  include ActiveModel::Model

  attr_accessor :documento

  validates :documento, cpf_cnpj: { type: :rg }
end

class CpfCnpjValidatorSpecificMessageDummy
  include ActiveModel::Model

  attr_accessor :documento, :cpf, :cnpj, :personalizado

  validates :documento, cpf_cnpj: { specific_message: true }
  validates :cpf, cpf_cnpj: { type: :cpf, specific_message: true }
  validates :cnpj, cpf_cnpj: { type: :cnpj, specific_message: true }
  validates :personalizado, cpf_cnpj: { specific_message: true, message: "documento ruim" }
end

RSpec.describe CpfCnpjValidator do
  it "has no errors for a valid CPF or CNPJ via the auto-detecting type" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "12.345.678/0001-95"
    )
    expect(record).to be_valid
  end

  it "accepts a valid alphanumeric CNPJ" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "12ABC34501DE35"
    )
    expect(record).to be_valid
  end

  it "adds an error for an invalid CPF" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-85",
      cnpj: "12.345.678/0001-95"
    )
    expect(record).not_to be_valid
    expect(record.errors[:cpf]).not_to be_empty
  end

  it "adds an error for an invalid CNPJ" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "12.345.678/0001-96"
    )
    expect(record).not_to be_valid
    expect(record.errors[:cnpj]).not_to be_empty
  end

  it "adds an error when a CPF is given where a CNPJ type is required" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "103.212.557-80"
    )
    expect(record).not_to be_valid
    expect(record.errors[:cnpj]).not_to be_empty
  end

  it "raises ArgumentError for an unknown type option" do
    record = CpfCnpjValidatorInvalidTypeDummy.new(documento: "103.212.557-80")
    expect { record.valid? }.to raise_error(ArgumentError)
  end
end

RSpec.describe CpfCnpjValidator, "allow_blank / allow_nil" do
  it "respects allow_blank" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "12.345.678/0001-95",
      cnpj_opcional: ""
    )
    expect(record).to be_valid
  end

  it "respects allow_nil, but still validates an empty string" do
    record = CpfCnpjValidatorDummy.new(documento: "103.212.557-80", cpf: "103.212.557-80", cnpj: "12.345.678/0001-95")
    expect(record).to be_valid

    record.cpf_opcional = ""
    expect(record).not_to be_valid
    expect(record.errors[:cpf_opcional]).not_to be_empty
  end
end

RSpec.describe CpfCnpjValidator, "error messages" do
  it "keeps the default :invalid error when specific_message is not set" do
    record = CpfCnpjValidatorDummy.new(documento: "000", cpf: "103.212.557-85", cnpj: "12.345.678/0001-96")
    record.valid?
    expect(record.errors.details[:cpf]).to eq([{ error: :invalid }])
    expect(record.errors[:cpf]).to eq(["is invalid"])
    expect(record.errors[:cnpj]).to eq(["is invalid"])
    expect(record.errors[:documento]).to eq(["is invalid"])
  end

  context "with specific_message: true" do
    let(:record) do
      CpfCnpjValidatorSpecificMessageDummy.new(
        documento: "000", cpf: "103.212.557-85", cnpj: "12.345.678/0001-96", personalizado: "000"
      )
    end

    after { I18n.locale = I18n.default_locale }

    it "uses a specific error key per document type" do
      record.valid?
      expect(record.errors.details[:cpf]).to eq([{ error: :invalid_cpf }])
      expect(record.errors.details[:cnpj]).to eq([{ error: :invalid_cnpj }])
      expect(record.errors.details[:documento]).to eq([{ error: :invalid_cpf_cnpj }])
    end

    it "translates the messages in English" do
      record.valid?
      expect(record.errors[:cpf]).to eq(["is not a valid CPF"])
      expect(record.errors[:cnpj]).to eq(["is not a valid CNPJ"])
      expect(record.errors[:documento]).to eq(["is not a valid CPF or CNPJ"])
    end

    it "translates the messages in Brazilian Portuguese" do
      I18n.available_locales += [:"pt-BR"] unless I18n.available_locales.include?(:"pt-BR")
      I18n.locale = :"pt-BR"
      record.valid?
      expect(record.errors[:cpf]).to eq(["não é um CPF válido"])
      expect(record.errors[:cnpj]).to eq(["não é um CNPJ válido"])
      expect(record.errors[:documento]).to eq(["não é um CPF ou CNPJ válido"])
    end

    it "still lets message: take precedence" do
      record.valid?
      expect(record.errors[:personalizado]).to eq(["documento ruim"])
    end

    it "adds no errors for valid documents" do
      valid = CpfCnpjValidatorSpecificMessageDummy.new(
        documento: "103.212.557-80", cpf: "103.212.557-80", cnpj: "12ABC34501DE35", personalizado: "103.212.557-80"
      )
      expect(valid).to be_valid
    end
  end
end
