module ApuracaoService
  class Processar
    def self.call(apuracao)
      new(apuracao).call
    end

    def initialize(apuracao)
      @apuracao = apuracao
    end

    def call
      return Result.failure("Apuração já está finalizada") if @apuracao.finalizada?

      notas_do_periodo = buscar_notas_do_periodo
      receita_bruta = calcular_receita_bruta(notas_do_periodo)
      resultado_das = DasCalculator.calcular(receita_bruta: receita_bruta)

      ActiveRecord::Base.transaction do
        @apuracao.update!(
          receita_bruta: receita_bruta,
          valor_das: resultado_das[:valor_das]
        )

        associar_notas(notas_do_periodo)
      end

      Result.success(@apuracao, notas_processadas: notas_do_periodo.count)
    rescue StandardError => e
      Result.failure(e.message)
    end

    private

    def buscar_notas_do_periodo
      NotaFiscal.saidas
                .do_periodo(@apuracao.data_inicio, @apuracao.data_fim)
                .where.not(id: @apuracao.notas_fiscais.pluck(:id))
    end

    def calcular_receita_bruta(notas_novas)
      # Receita bruta = notas já associadas + notas novas
      receita_existente = @apuracao.notas_fiscais.sum(&:valor_base_calculo)
      receita_nova = notas_novas.sum(&:valor_base_calculo)
      receita_existente + receita_nova
    end

    def associar_notas(notas)
      notas.each do |nota|
        ApuracaoNotaFiscal.find_or_create_by!(
          apuracao: @apuracao,
          nota_fiscal: nota
        )
      end
    end

    class Result
      attr_reader :apuracao, :errors, :notas_processadas

      def initialize(success:, apuracao: nil, errors: nil, notas_processadas: nil)
        @success = success
        @apuracao = apuracao
        @errors = errors
        @notas_processadas = notas_processadas
      end

      def self.success(apuracao, notas_processadas: nil)
        new(success: true, apuracao: apuracao, notas_processadas: notas_processadas)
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
