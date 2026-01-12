module NotaFiscalService
  class Create
    def self.call(params)
      new(params).call
    end

    def initialize(params)
      @params = params
    end

    def call
      nota_fiscal = NotaFiscal.new(@params)

      if nota_fiscal.save
        Result.success(nota_fiscal)
      else
        Result.failure(nota_fiscal.errors)
      end
    end

    class Result
      attr_reader :nota_fiscal, :errors

      def initialize(success:, nota_fiscal: nil, errors: nil)
        @success = success
        @nota_fiscal = nota_fiscal
        @errors = errors
      end

      def self.success(nota_fiscal)
        new(success: true, nota_fiscal: nota_fiscal)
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
