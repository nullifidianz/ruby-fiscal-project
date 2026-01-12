class CreateApuracoes < ActiveRecord::Migration[8.1]
  def change
    create_table :apuracoes do |t|
      t.integer :mes_referencia, null: false
      t.integer :ano_referencia, null: false
      t.date :data_inicio, null: false
      t.date :data_fim, null: false
      t.decimal :receita_bruta, precision: 10, scale: 2, default: 0.0
      t.decimal :valor_das, precision: 10, scale: 2, default: 0.0
      t.integer :status, null: false, default: 0
      t.datetime :finalizada_em

      t.timestamps
    end

    add_index :apuracoes, [:mes_referencia, :ano_referencia], unique: true
  end
end
