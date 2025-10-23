class Proprietario < ApplicationRecord
  self.table_name = 'proprietario.proprietarios'

  has_many :veiculos, class_name: 'Veiculo', foreign_key: 'proprietario_id'
end
