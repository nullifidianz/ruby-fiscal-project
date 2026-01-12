class ApuracoesController < ApplicationController
  before_action :set_apuracao, only: [:show, :processar, :finalizar]

  def index
    @apuracoes = Apuracao.order(ano_referencia: :desc, mes_referencia: :desc)
  end

  def show
  end

  def new
    @apuracao = Apuracao.new
  end

  def create
    result = ApuracaoService::Create.call(
      mes: params[:apuracao][:mes_referencia],
      ano: params[:apuracao][:ano_referencia]
    )

    if result.success?
      redirect_to result.apuracao, notice: "Apuração criada com sucesso."
    else
      @apuracao = Apuracao.new(apuracao_params)
      flash.now[:alert] = "Erro ao criar apuração."
      render :new, status: :unprocessable_entity
    end
  end

  def processar
    result = ApuracaoService::Processar.call(@apuracao)

    if result.success?
      redirect_to @apuracao, notice: "Apuração processada com sucesso. #{result.notas_processadas} nota(s) processada(s)."
    else
      redirect_to @apuracao, alert: "Erro ao processar apuração: #{result.errors}"
    end
  end

  def finalizar
    result = ApuracaoService::Finalizar.call(@apuracao)

    if result.success?
      redirect_to @apuracao, notice: "Apuração finalizada com sucesso."
    else
      redirect_to @apuracao, alert: "Erro ao finalizar apuração: #{result.errors}"
    end
  end

  private

  def set_apuracao
    @apuracao = Apuracao.find(params[:id])
  end

  def apuracao_params
    params.require(:apuracao).permit(:mes_referencia, :ano_referencia)
  end
end
