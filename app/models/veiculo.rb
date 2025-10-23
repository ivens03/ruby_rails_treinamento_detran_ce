class Veiculo < ApplicationRecord
  belongs_to :proprietario, class_name: 'Proprietario', foreign_key: 'proprietario_id'
end
