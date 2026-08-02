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
    end
  end
end
