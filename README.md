# Sistema de Apuração Tributária - MVP

Sistema para apuração mensal do DAS (Documento de Arrecadação do Simples Nacional) com foco em:
- **Modelagem imutável**: Notas fiscais e apurações não podem ser alteradas após criação/finalização
- **Cálculo determinístico**: Mesmas entradas sempre produzem o mesmo resultado
- **Regras fiscais**: Simulação simplificada do Simples Nacional
- **Rails bem usado**: Service objects, value objects, concerns, testes

## Requisitos

- Ruby 3.4.8 (conforme `.ruby-version`)
- Bundler
- SQLite3

## Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd poc-fiscal
```

2. Instale as dependências:
```bash
bundle install
```

3. Configure o banco de dados:
```bash
bin/rails db:create db:migrate
```

Ou use o script de setup automático:
```bash
bin/setup
```

## Como Rodar o Projeto

### Modo Desenvolvimento

Para iniciar o servidor de desenvolvimento:

```bash
bin/dev
```

Ou manualmente:

```bash
bin/rails server
```

O servidor estará disponível em `http://localhost:3000`

### Console Rails

Para acessar o console interativo:

```bash
bin/rails console
```

## Como Testar

### Testes Automatizados

Execute a suíte de testes:

```bash
bin/rails test
```

Para executar testes específicos:

```bash
# Testar apenas models
bin/rails test test/models

# Testar apenas services
bin/rails test test/services

# Testar apenas controllers
bin/rails test test/controllers

# Testar um arquivo específico
bin/rails test test/models/nota_fiscal_test.rb
```

### Teste Manual via Interface Web

1. **Acesse a aplicação**: `http://localhost:3000`

2. **Cadastre Notas Fiscais**:
   - Clique em "Notas Fiscais" no menu
   - Clique em "Nova Nota Fiscal"
   - Preencha os campos:
     - Número: ex: "000001"
     - Série: ex: "1"
     - Data de Emissão: ex: "2024-01-15"
     - Valor Total: ex: "1000.00"
     - Valor Base Cálculo: ex: "1000.00"
     - Tipo: "Saída"
     - CNPJ Emitente: ex: "12345678000190"
     - CNPJ Destinatário: ex: "98765432000110"
   - Clique em "Criar Nota Fiscal"

3. **Crie uma Apuração**:
   - Clique em "Apurações" no menu
   - Clique em "Nova Apuração"
   - Selecione o mês e ano (ex: Janeiro 2024)
   - Clique em "Criar Apuração"

4. **Processe a Apuração**:
   - Na página da apuração criada, clique em "Processar Notas"
   - O sistema buscará todas as notas fiscais de saída do período
   - Calculará a receita bruta e o DAS automaticamente

5. **Finalize a Apuração**:
   - Após processar, clique em "Finalizar Apuração"
   - A apuração ficará imutável

6. **Visualize o Relatório**:
   - Após finalizar, clique em "Ver Relatório"
   - O relatório mostrará detalhes do cálculo do DAS

### Teste Manual via Console Rails

```ruby
# Criar uma nota fiscal
nota = NotaFiscal.create!(
  numero: "000001",
  serie: "1",
  data_emissao: Date.new(2024, 1, 15),
  valor_total: 1000.00,
  valor_base_calculo: 1000.00,
  tipo: :saida,
  cnpj_emitente: "12345678000190",
  cnpj_destinatario: "98765432000110"
)

# Criar uma apuração
result = ApuracaoService::Create.call(mes: 1, ano: 2024)
apuracao = result.apuracao

# Processar a apuração
ApuracaoService::Processar.call(apuracao)

# Verificar receita bruta e DAS
puts "Receita Bruta: #{apuracao.receita_bruta}"
puts "Valor DAS: #{apuracao.valor_das}"

# Finalizar apuração
ApuracaoService::Finalizar.call(apuracao)

# Testar cálculo do DAS diretamente
resultado = DasCalculator.calcular(receita_bruta: 200000)
puts resultado.inspect
# => {receita_bruta: 200000, aliquota_percentual: 7.5, valor_das: 15000.0, ...}
```

## Estrutura do Projeto

```
app/
├── controllers/
│   ├── apuracoes_controller.rb
│   ├── notas_fiscais_controller.rb
│   └── relatorios_controller.rb
├── models/
│   ├── concerns/
│   │   └── imutavel.rb
│   ├── apuracao.rb
│   ├── apuracao_nota_fiscal.rb
│   └── nota_fiscal.rb
├── services/
│   ├── apuracao_service/
│   │   ├── create.rb
│   │   ├── finalizar.rb
│   │   └── processar.rb
│   ├── das_calculator.rb
│   └── nota_fiscal_service/
│       └── create.rb
└── value_objects/
    └── fiscal/
        ├── aliquota.rb
        └── periodo.rb
```

## Funcionalidades Principais

### Notas Fiscais
- Cadastro de notas fiscais (entrada/saída)
- Validação de campos obrigatórios
- Imutabilidade após criação
- Visualização de detalhes

### Apurações
- Criação de apuração mensal
- Processamento automático de notas do período
- Cálculo automático de receita bruta e DAS
- Finalização (torna imutável)
- Validação de duplicidade por período

### Relatórios
- Visualização detalhada da apuração
- Explicação do cálculo do DAS
- Listagem de todas as notas fiscais incluídas
- Detalhamento da faixa de alíquota aplicada

## Regras Fiscais (Simples Nacional - Mockado)

### Tabela de Alíquotas

- Até R$ 180.000: 6%
- R$ 180.001 - R$ 360.000: 7.5%
- R$ 360.001 - R$ 720.000: 9.5%
- Acima de R$ 720.000: 11%

### Cálculo do DAS

```
Receita Bruta Mensal = Soma de todas as notas fiscais de saída do período
Valor DAS = Receita Bruta × Alíquota (conforme faixa)
```

## Princípios de Imutabilidade

- **Notas Fiscais**: Não podem ser alteradas após criação
- **Apurações**: Não podem ser alteradas após finalização
- **Associações**: Uma vez criadas, não podem ser removidas

## Tecnologias Utilizadas

- Ruby on Rails 8.1.2
- SQLite3
- Hotwire (Turbo + Stimulus)
- Propshaft (asset pipeline)

## Desenvolvimento

### Executar migrações

```bash
bin/rails db:migrate
```

### Reverter migrações

```bash
bin/rails db:rollback
```

### Resetar banco de dados

```bash
bin/rails db:reset
```

### Verificar rotas

```bash
bin/rails routes
```

### Verificar código (Rubocop)

```bash
bin/rubocop
```

## Notas Importantes

⚠️ **Este é um sistema de demonstração (MVP)**. Os cálculos são baseados em uma tabela mockada do Simples Nacional e **não devem ser utilizados para fins fiscais reais**.

O sistema foi desenvolvido para demonstrar:
- Modelagem correta de dados fiscais
- Princípios de imutabilidade
- Cálculos determinísticos
- Boas práticas Rails (service objects, value objects, concerns)
