# frozen_string_literal: true

module CpfCnpjPlus
  module Generator
    # Responsável por gerar números de CNPJ válidos aleatoriamente.
    # Suporta geração no formato numérico tradicional e no novo formato
    # alfanumérico, calculando os dígitos verificadores conforme a Receita Federal.
    class Cnpj
      DIGITS = ("0".."9").to_a.freeze
      LETTERS = ("A".."Z").to_a.freeze
      ALPHANUMERIC = (DIGITS + LETTERS).freeze

      WEIGHTS_1D = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2].freeze
      WEIGHTS_2D = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2].freeze

      def self.generate(alphanumeric: false)
        loop do
          base = build_base(alphanumeric)
          cnpj = build_cnpj(base)
          return cnpj unless Validator::Cnpj.cnpj_not_valid?(cnpj)
        end
      end

      def self.build_base(alphanumeric)
        if alphanumeric
          # Garante ao menos uma letra para ser genuinamente alfanumérico
          base = Array.new(12) { ALPHANUMERIC.sample }
          base[rand(0..11)] = LETTERS.sample
          base
        else
          Array.new(12) { DIGITS.sample }
        end
      end

      def self.build_cnpj(base)
        values = base.map { |c| char_to_value(c) }
        d1 = calculate_digit(values, WEIGHTS_1D)
        d2 = calculate_digit(values + [d1], WEIGHTS_2D)
        base.join + "#{d1}#{d2}"
      end

      def self.char_to_value(char)
        char.ord - 48
      end

      def self.calculate_digit(values, weights)
        soma = weights.each_with_index.sum { |w, i| values[i] * w }
        result = (soma * 10) % 11
        result == 10 ? 0 : result
      end
    end
  end
end
