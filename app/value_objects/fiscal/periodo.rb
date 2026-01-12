module Fiscal
  class Periodo
    attr_reader :mes, :ano

    def initialize(mes:, ano:)
      @mes = mes.to_i
      @ano = ano.to_i
      validate!
    end

    def data_inicio
      Date.new(ano, mes, 1)
    end

    def data_fim
      data_inicio.end_of_month
    end

    def to_s
      "#{mes.to_s.rjust(2, '0')}/#{ano}"
    end

    def ==(other)
      return false unless other.is_a?(Periodo)

      mes == other.mes && ano == other.ano
    end

    def eql?(other)
      self == other
    end

    def hash
      [mes, ano].hash
    end

    private

    def validate!
      raise ArgumentError, "Mês deve estar entre 1 e 12" unless (1..12).cover?(mes)
      raise ArgumentError, "Ano deve estar entre 2000 e 2100" unless (2000..2100).cover?(ano)
    end
  end
end
