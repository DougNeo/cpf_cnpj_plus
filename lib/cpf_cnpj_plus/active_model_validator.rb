# frozen_string_literal: true

require "active_model"
require_relative "../cpf_cnpj_plus"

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
#   end
class CpfCnpjValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    return if options[:allow_nil] && value.nil?
    return if options[:allow_blank] && (value.nil? || value.to_s.strip.empty?)

    record.errors.add(attribute, options.fetch(:message, :invalid)) unless valid_document?(value)
  end

  private

  def valid_document?(value)
    case options[:type]&.to_sym
    when :cpf then CpfCnpjPlus.valid_cpf?(value)
    when :cnpj then CpfCnpjPlus.valid_cnpj?(value)
    when nil then CpfCnpjPlus.valid?(value)
    else
      raise ArgumentError, "type deve ser :cpf ou :cnpj (recebido: #{options[:type].inspect})"
    end
  end
end
