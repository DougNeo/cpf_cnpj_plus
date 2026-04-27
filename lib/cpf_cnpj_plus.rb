# frozen_string_literal: true

require_relative "cpf_cnpj_plus/version"
require_relative "cpf_cnpj_plus/validator"
require_relative "cpf_cnpj_plus/formatter"
require_relative "cpf_cnpj_plus/generator"

# Módulo principal da gem cpf_cnpj_plus.
# Fornece métodos para validação, geração e formatação de CPFs e CNPJs,
# incluindo suporte ao novo padrão de CNPJ alfanumérico.
module CpfCnpjPlus
  class Error < StandardError; end

  # CPF
  def self.valid_cpf?(cpf)
    CpfCnpjPlus::Validator::Cpf.valid?(cpf)
  end

  def self.format_cpf(cpf)
    CpfCnpjPlus::Formatter::Cpf.format(cpf)
  end

  def self.generate_cpf
    CpfCnpjPlus::Generator::Cpf.generate
  end

  # CNPJ

  def self.valid_cnpj?(cnpj)
    CpfCnpjPlus::Validator::Cnpj.valid?(cnpj)
  end

  def self.format_cnpj(cnpj)
    CpfCnpjPlus::Formatter::Cnpj.format(cnpj)
  end

  def self.generate_cnpj(alphanumeric: false)
    CpfCnpjPlus::Generator::Cnpj.generate(alphanumeric: alphanumeric)
  end
end
