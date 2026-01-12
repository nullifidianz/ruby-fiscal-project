class DasCalculator
  def self.calcular(receita_bruta:)
    new(receita_bruta: receita_bruta).calcular
  end

  def initialize(receita_bruta:)
    @receita_bruta = receita_bruta.to_d
  end

  def calcular
    aliquota = Fiscal::Aliquota.new(receita_bruta: @receita_bruta)
    {
      receita_bruta: @receita_bruta,
      aliquota_percentual: aliquota.percentual,
      valor_das: aliquota.valor_das,
      faixa: aliquota.faixa
    }
  end
end
