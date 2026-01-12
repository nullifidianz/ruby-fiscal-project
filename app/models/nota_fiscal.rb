class NotaFiscal < ApplicationRecord
  include Imutavel

  enum :tipo, { entrada: 0, saida: 1 }

  validates :numero, presence: true, uniqueness: { scope: :serie }
  validates :serie, presence: true
  validates :data_emissao, presence: true
  validates :valor_total, presence: true, numericality: { greater_than: 0 }
  validates :valor_base_calculo, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :tipo, presence: true
  validates :cnpj_emitente, presence: true
  validates :cnpj_destinatario, presence: true

  has_many :apuracao_notas_fiscais, class_name: "ApuracaoNotaFiscal", dependent: :restrict_with_error
  has_many :apuracoes, through: :apuracao_notas_fiscais, class_name: "Apuracao"

  scope :saidas, -> { where(tipo: :saida) }
  scope :do_periodo, ->(data_inicio, data_fim) { where(data_emissao: data_inicio..data_fim) }
end
