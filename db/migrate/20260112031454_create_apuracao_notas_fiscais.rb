class CreateApuracaoNotasFiscais < ActiveRecord::Migration[8.1]
  def change
    create_table :apuracao_notas_fiscais do |t|
      t.references :apuracao, null: false, foreign_key: true
      t.references :nota_fiscal, null: false, foreign_key: true

      t.timestamps
    end

    add_index :apuracao_notas_fiscais, [:apuracao_id, :nota_fiscal_id], unique: true, name: "index_apuracao_notas_fiscais_unique"
  end
end
