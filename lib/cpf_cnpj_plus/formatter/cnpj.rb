# frozen_string_literal: true

module CpfCnpjPlus
  module Formatter
    # Responsável por formatar números de CNPJ para exibição.
    # Suporta o formato numérico tradicional e o novo formato alfanumérico,
    # aplicando a máscara padrão XX.XXX.XXX/XXXX-XX.
    class Cnpj
      def self.format(cnpj, strict: false)
        cleaned = cnpj.to_s.upcase.gsub(/[^A-Z0-9]/, "")
        return nil unless cleaned.length == 14
        return nil if strict && !Validator::Cnpj.valid?(cleaned)

        "#{cleaned[0..1]}.#{cleaned[2..4]}.#{cleaned[5..7]}/#{cleaned[8..11]}-#{cleaned[12..13]}"
      end

      # Mascara o CNPJ para exibição segura, ocultando os 2 primeiros
      # caracteres e os dígitos verificadores: "**.345.678/0001-**".
      def self.mask(cnpj, strict: false)
        formatted = format(cnpj, strict: strict)
        return nil unless formatted

        "**#{formatted[2..-3]}**"
      end
    end
  end
end
