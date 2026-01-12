module ApuracaoService
  class Finalizar
    def self.call(apuracao)
      new(apuracao).call
    end

    def initialize(apuracao)
      @apuracao = apuracao
    end

    def call
      return Result.failure("Apuração já está finalizada") if @apuracao.finalizada?

      # Atualiza diretamente no banco sem validações/callbacks, pois estamos apenas finalizando
      @apuracao.update_columns(
        status: Apuracao.statuses[:finalizada],
        finalizada_em: Time.current,
        updated_at: Time.current
      )

      # Recarrega o objeto para ter os valores atualizados
      @apuracao.reload
      @apuracao.readonly!

      Result.success(@apuracao)
    rescue StandardError => e
      Result.failure(e.message)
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
