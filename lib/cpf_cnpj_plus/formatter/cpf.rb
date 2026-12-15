# frozen_string_literal: true

module CpfCnpjPlus
  module Formatter
    # Responsável por formatar números de CPF para exibição.
    # Aplica a máscara padrão XXX.XXX.XXX-XX a partir de uma string numérica.
    class Cpf
      def self.format(cpf, strict: false)
        cleaned = cpf.to_s.gsub(/[^0-9]/, "")
        return nil unless cleaned.length == 11
        return nil if strict && !Validator::Cpf.valid?(cleaned)

        "#{cleaned[0..2]}.#{cleaned[3..5]}.#{cleaned[6..8]}-#{cleaned[9..10]}"
      end

      # Mascara o CPF para exibição segura (LGPD), ocultando os 3 primeiros
      # dígitos e os dígitos verificadores: "***.456.789-**".
      def self.mask(cpf, strict: false)
        formatted = format(cpf, strict: strict)
        return nil unless formatted

        "***#{formatted[3..-3]}**"
      end
    end
  end
end
