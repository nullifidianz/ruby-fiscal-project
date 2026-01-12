module Imutavel
  extend ActiveSupport::Concern

  included do
    before_update :bloquear_alteracao, if: :imutavel?
  end

  def imutavel?
    # Sobrescrever em models que incluem este concern
    true
  end

  def bloquear_alteracao
    errors.add(:base, "este registro não pode ser alterado")
    throw(:abort)
  end

  def readonly!
    # Marca o registro como readonly para evitar alterações via código
    @readonly = true
  end

  def readonly?
    @readonly == true
  end
end
