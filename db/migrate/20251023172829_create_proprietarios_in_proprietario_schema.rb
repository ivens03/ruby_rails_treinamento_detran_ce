class CreateProprietariosInProprietarioSchema < ActiveRecord::Migration[8.1]
  def change
    # Cria a tabela dentro do schema 'proprietario'
    create_table 'proprietario.proprietarios', id: :uuid, default: 'gen_random_uuid()' do |t|
      t.string :cpfCnpj
      t.string :nome
      t.string :endereco

      t.timestamps
    end
  end
end
