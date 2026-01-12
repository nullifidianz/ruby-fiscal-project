class RelatoriosController < ApplicationController
  def show
    @apuracao = Apuracao.find(params[:id])
    
    unless @apuracao.finalizada?
      redirect_to @apuracao, alert: "Apenas apurações finalizadas podem ter relatório gerado."
      return
    end

    @aliquota = Fiscal::Aliquota.new(receita_bruta: @apuracao.receita_bruta)
  end
end
