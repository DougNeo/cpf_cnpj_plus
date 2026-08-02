# frozen_string_literal: true

require "active_model"
require "cpf_cnpj_plus/active_model_validator"

class CpfCnpjValidatorDummy
  include ActiveModel::Model

  attr_accessor :documento, :cpf, :cnpj, :cnpj_opcional

  validates :documento, cpf_cnpj: true
  validates :cpf, cpf_cnpj: { type: :cpf }
  validates :cnpj, cpf_cnpj: { type: :cnpj }
  validates :cnpj_opcional, cpf_cnpj: { type: :cnpj }, allow_blank: true
end

class CpfCnpjValidatorInvalidTypeDummy
  include ActiveModel::Model

  attr_accessor :documento

  validates :documento, cpf_cnpj: { type: :rg }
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

  it "respects allow_blank" do
    record = CpfCnpjValidatorDummy.new(
      documento: "103.212.557-80",
      cpf: "103.212.557-80",
      cnpj: "12.345.678/0001-95",
      cnpj_opcional: ""
    )
    expect(record).to be_valid
  end
end
