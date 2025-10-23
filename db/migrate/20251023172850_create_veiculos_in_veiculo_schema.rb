class CreateVeiculosInVeiculoSchema < ActiveRecord::Migration[8.1]
  def change
    # Cria a tabela dentro do schema 'veiculo'
    create_table 'veiculo.veiculos', id: :uuid, default: 'gen_random_uuid()' do |t|
      t.string :placa
      t.string :renavam
      # Cria a coluna proprietario_id e a foreign key
      t.references :proprietario, foreign_key: { to_table: 'proprietario.proprietarios' }, type: :uuid

      t.timestamps
    end
    # Se quiser forçar o sequence para o ID se não usar UUID:
    # execute "ALTER SEQUENCE veiculo.veiculos_id_seq OWNED BY veiculo.veiculos.id;"
  end
end