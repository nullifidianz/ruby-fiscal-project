module Fiscal
  class Aliquota
    # Tabela mockada do Simples Nacional baseada em faixas de receita
    TABELA_ALIQUOTAS = [
      { limite: 180_000.00, aliquota: 0.06 },
      { limite: 360_000.00, aliquota: 0.075 },
      { limite: 720_000.00, aliquota: 0.095 },
      { limite: Float::INFINITY, aliquota: 0.11 }
    ].freeze

    attr_reader :receita_bruta, :valor

    def initialize(receita_bruta:)
      @receita_bruta = receita_bruta.to_d
      @valor = calcular_aliquota
    end

    def valor_das
      (receita_bruta * valor).round(2)
    end

    def percentual
      (valor * 100).round(2)
    end

    def faixa
      TABELA_ALIQUOTAS.find { |faixa| receita_bruta <= faixa[:limite] }
    end

    private

    def calcular_aliquota
      faixa = TABELA_ALIQUOTAS.find { |f| receita_bruta <= f[:limite] }
      faixa[:aliquota]
    end
  end
end
