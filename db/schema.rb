# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_12_031454) do
  create_table "apuracao_notas_fiscais", force: :cascade do |t|
    t.integer "apuracao_id", null: false
    t.datetime "created_at", null: false
    t.integer "nota_fiscal_id", null: false
    t.datetime "updated_at", null: false
    t.index ["apuracao_id", "nota_fiscal_id"], name: "index_apuracao_notas_fiscais_unique", unique: true
    t.index ["apuracao_id"], name: "index_apuracao_notas_fiscais_on_apuracao_id"
    t.index ["nota_fiscal_id"], name: "index_apuracao_notas_fiscais_on_nota_fiscal_id"
  end

  create_table "apuracoes", force: :cascade do |t|
    t.integer "ano_referencia", null: false
    t.datetime "created_at", null: false
    t.date "data_fim", null: false
    t.date "data_inicio", null: false
    t.datetime "finalizada_em"
    t.integer "mes_referencia", null: false
    t.decimal "receita_bruta", precision: 10, scale: 2, default: "0.0"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_das", precision: 10, scale: 2, default: "0.0"
    t.index ["mes_referencia", "ano_referencia"], name: "index_apuracoes_on_mes_referencia_and_ano_referencia", unique: true
  end

  create_table "notas_fiscais", force: :cascade do |t|
    t.string "cnpj_destinatario", null: false
    t.string "cnpj_emitente", null: false
    t.datetime "created_at", null: false
    t.date "data_emissao", null: false
    t.string "numero", null: false
    t.string "serie", null: false
    t.integer "tipo", null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_base_calculo", precision: 10, scale: 2, null: false
    t.decimal "valor_total", precision: 10, scale: 2, null: false
    t.index ["numero", "serie"], name: "index_notas_fiscais_on_numero_and_serie", unique: true
  end

  add_foreign_key "apuracao_notas_fiscais", "apuracoes"
  add_foreign_key "apuracao_notas_fiscais", "notas_fiscais"
end
