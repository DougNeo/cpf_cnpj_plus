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

  def self.format_cpf(cpf, strict: false)
    CpfCnpjPlus::Formatter::Cpf.format(cpf, strict: strict)
  end

  def self.mask_cpf(cpf, strict: false)
    CpfCnpjPlus::Formatter::Cpf.mask(cpf, strict: strict)
  end

  def self.generate_cpf
    CpfCnpjPlus::Generator::Cpf.generate
  end

  # CNPJ

  def self.valid_cnpj?(cnpj)
    CpfCnpjPlus::Validator::Cnpj.valid?(cnpj)
  end

  def self.format_cnpj(cnpj, strict: false)
    CpfCnpjPlus::Formatter::Cnpj.format(cnpj, strict: strict)
  end

  def self.mask_cnpj(cnpj, strict: false)
    CpfCnpjPlus::Formatter::Cnpj.mask(cnpj, strict: strict)
  end

  def self.generate_cnpj(alphanumeric: false)
    CpfCnpjPlus::Generator::Cnpj.generate(alphanumeric: alphanumeric)
  end

  def self.alphanumeric_cnpj?(cnpj)
    CpfCnpjPlus::Validator::Cnpj.alphanumeric?(cnpj)
  end

  # API unificada (detecta CPF ou CNPJ pelo tamanho do documento)

  def self.valid?(doc)
    case document_type(doc)
    when :cpf then valid_cpf?(doc)
    when :cnpj then valid_cnpj?(doc)
    else false
    end
  end

  def self.format(doc, strict: false)
    case document_type(doc)
    when :cpf then format_cpf(doc, strict: strict)
    when :cnpj then format_cnpj(doc, strict: strict)
    end
  end

  def self.mask(doc, strict: false)
    case document_type(doc)
    when :cpf then mask_cpf(doc, strict: strict)
    when :cnpj then mask_cnpj(doc, strict: strict)
    end
  end

  def self.generate(type, alphanumeric: false)
    case type.to_s.downcase
    when "cpf" then generate_cpf
    when "cnpj" then generate_cnpj(alphanumeric: alphanumeric)
    else
      raise ArgumentError, "type deve ser :cpf ou :cnpj (recebido: #{type.inspect})"
    end
  end

  def self.document_type(doc)
    case doc.to_s.upcase.gsub(/[^A-Z0-9]/, "").length
    when 11 then :cpf
    when 14 then :cnpj
    end
  end
  private_class_method :document_type
end
