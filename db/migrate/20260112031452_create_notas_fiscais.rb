class CreateNotasFiscais < ActiveRecord::Migration[8.1]
  def change
    create_table :notas_fiscais do |t|
      t.string :numero, null: false
      t.string :serie, null: false
      t.date :data_emissao, null: false
      t.decimal :valor_total, precision: 10, scale: 2, null: false
      t.decimal :valor_base_calculo, precision: 10, scale: 2, null: false
      t.integer :tipo, null: false
      t.string :cnpj_emitente, null: false
      t.string :cnpj_destinatario, null: false

      t.timestamps
    end

    add_index :notas_fiscais, [:numero, :serie], unique: true
  end
end
