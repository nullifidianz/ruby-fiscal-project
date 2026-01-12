class NotasFiscaisController < ApplicationController
  before_action :set_nota_fiscal, only: [:show]

  def index
    @notas_fiscais = NotaFiscal.order(data_emissao: :desc, created_at: :desc)
  end

  def show
  end

  def new
    @nota_fiscal = NotaFiscal.new
  end

  def create
    result = NotaFiscalService::Create.call(nota_fiscal_params)

    if result.success?
      redirect_to result.nota_fiscal, notice: "Nota fiscal criada com sucesso."
    else
      @nota_fiscal = NotaFiscal.new(nota_fiscal_params)
      flash.now[:alert] = "Erro ao criar nota fiscal."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_nota_fiscal
    @nota_fiscal = NotaFiscal.find(params[:id])
  end

  def nota_fiscal_params
    params.require(:nota_fiscal).permit(
      :numero, :serie, :data_emissao, :valor_total,
      :valor_base_calculo, :tipo, :cnpj_emitente, :cnpj_destinatario
    )
  end
end
