# frozen_string_literal: true

require "active_model"
require_relative "../cpf_cnpj_plus"

# Traduções das mensagens específicas (en e pt-BR). São adicionadas ao fim do
# load_path, então traduções da própria aplicação têm precedência.
I18n.load_path += Dir[File.expand_path("locale/*.yml", __dir__)]

# Validador ActiveModel opcional. Não é carregado por padrão junto com a gem —
# quem quiser usar em um model Rails/ActiveModel deve fazer:
#
#   require "cpf_cnpj_plus/active_model_validator"
#
#   class Empresa
#     include ActiveModel::Model
#     attr_accessor :cnpj
#
#     validates :cnpj, cpf_cnpj: true                # detecta CPF ou CNPJ pelo tamanho
#     validates :cnpj, cpf_cnpj: { type: :cnpj }      # aceita só CNPJ (numérico ou alfanumérico)
#     validates :cpf,  cpf_cnpj: { type: :cpf }       # aceita só CPF
#
#     # mensagem específica ("não é um CPF válido") em vez do :invalid padrão
#     validates :cpf,  cpf_cnpj: { type: :cpf, specific_message: true }
#   end
class CpfCnpjValidator < ActiveModel::EachValidator
  SPECIFIC_MESSAGES = { cpf: :invalid_cpf, cnpj: :invalid_cnpj, nil => :invalid_cpf_cnpj }.freeze

  def validate_each(record, attribute, value)
    return if options[:allow_nil] && value.nil?
    return if options[:allow_blank] && (value.nil? || value.to_s.strip.empty?)

    record.errors.add(attribute, options.fetch(:message, error_key)) unless valid_document?(value)
  end

  private

  def type
    options[:type]&.to_sym
  end

  def error_key
    options[:specific_message] ? SPECIFIC_MESSAGES.fetch(type) : :invalid
  end

  def valid_document?(value)
    case type
    when :cpf then CpfCnpjPlus.valid_cpf?(value)
    when :cnpj then CpfCnpjPlus.valid_cnpj?(value)
    when nil then CpfCnpjPlus.valid?(value)
    else
      raise ArgumentError, "type deve ser :cpf ou :cnpj (recebido: #{options[:type].inspect})"
    end
  end
end
