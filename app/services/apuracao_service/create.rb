module ApuracaoService
  class Create
    def self.call(mes:, ano:)
      new(mes: mes, ano: ano).call
    end

    def initialize(mes:, ano:)
      @mes = mes.to_i
      @ano = ano.to_i
    end

    def call
      periodo = Fiscal::Periodo.new(mes: @mes, ano: @ano)

      apuracao = Apuracao.new(
        mes_referencia: periodo.mes,
        ano_referencia: periodo.ano,
        data_inicio: periodo.data_inicio,
        data_fim: periodo.data_fim,
        receita_bruta: 0.0,
        valor_das: 0.0,
        status: :em_andamento
      )

      if apuracao.save
        Result.success(apuracao)
      else
        Result.failure(apuracao.errors)
      end
    end

    class Result
      attr_reader :apuracao, :errors

      def initialize(success:, apuracao: nil, errors: nil)
        @success = success
        @apuracao = apuracao
        @errors = errors
      end

      def self.success(apuracao)
        new(success: true, apuracao: apuracao)
      end

      def self.failure(errors)
        new(success: false, errors: errors)
      end

      def success?
        @success
      end

      def failure?
        !@success
      end
    end
  end
end
