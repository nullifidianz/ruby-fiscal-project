class ApuracaoNotaFiscal < ApplicationRecord
  belongs_to :apuracao
  belongs_to :nota_fiscal

  validates :apuracao_id, uniqueness: { scope: :nota_fiscal_id }
end
