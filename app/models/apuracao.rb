class Apuracao < ApplicationRecord
  include Imutavel

  enum :status, { em_andamento: 0, finalizada: 1 }

  validates :mes_referencia, presence: true, inclusion: { in: 1..12 }
  validates :ano_referencia, presence: true, numericality: { greater_than: 2000, less_than_or_equal_to: 2100 }
  validates :data_inicio, presence: true
  validates :data_fim, presence: true
  validates :receita_bruta, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :valor_das, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true
  validate :periodo_valido
  validate :nao_permite_duplicata

  has_many :apuracao_notas_fiscais, class_name: "ApuracaoNotaFiscal", dependent: :restrict_with_error
  has_many :notas_fiscais, through: :apuracao_notas_fiscais, class_name: "NotaFiscal"

  scope :por_periodo, ->(mes, ano) { where(mes_referencia: mes, ano_referencia: ano) }

  def finalizada?
    status == "finalizada"
  end

  def imutavel?
    finalizada?
  end

  private

  def periodo_valido
    return unless data_inicio && data_fim

    errors.add(:data_fim, "deve ser posterior à data de início") if data_fim < data_inicio
  end

  def nao_permite_duplicata
    return unless mes_referencia && ano_referencia

    existing = Apuracao.where(mes_referencia: mes_referencia, ano_referencia: ano_referencia)
    existing = existing.where.not(id: id) unless new_record?

    errors.add(:base, "já existe uma apuração para este período") if existing.exists?
  end
end
