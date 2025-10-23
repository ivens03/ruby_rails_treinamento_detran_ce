class VeiculosController < ApplicationController
  # 1. Adiciona o set_proprietarios para new e edit E AGORA PARA CREATE
  before_action :set_proprietarios, only: %i[ new edit create ]
  before_action :set_veiculo, only: %i[ show edit update destroy ]

  # GET /veiculos or /veiculos.json
  def index
    @veiculos = Veiculo.all
  end

  # GET /veiculos/1 or /veiculos/1.json
  def show
  end

  # GET /veiculos/new
  def new
    @veiculo = Veiculo.new
  end

  # GET /veiculos/1/edit
  def edit
  end

  # POST /veiculos or /veiculos.json
  def create
    @veiculo = Veiculo.new(veiculo_params)

    respond_to do |format|
      if @veiculo.save
        format.html { redirect_to @veiculo, notice: "Veiculo was successfully created." }
        format.json { render :show, status: :created, location: @veiculo }
      else
        # Se falhar, renderiza :new, e o before_action garante que @proprietarios está definido.
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @veiculo.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /veiculos/1 or /veiculos/1.json
  def update
    respond_to do |format|
      if @veiculo.update(veiculo_params)
        format.html { redirect_to @veiculo, notice: "Veiculo was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @veiculo }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @veiculo.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /veiculos/1 or /veiculos/1.json
  def destroy
    @veiculo.destroy!

    respond_to do |format|
      format.html { redirect_to veiculos_path, notice: "Veiculo was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
  # 2. Novo método para buscar Proprietarios
  def set_proprietarios
    # Assume que o model Proprietario.rb está configurado com self.table_name = 'proprietario.proprietarios'
    @proprietarios = Proprietario.all.order(:nome)
  end

  # Use callbacks to share common setup or constraints between actions.
  def set_veiculo
    # Correção: O método correto para encontrar por ID é params[:id]
    @veiculo = Veiculo.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def veiculo_params
    # Correção: O método padrão do Rails é params.require(:model).permit(:attributes)
    # Garante que :proprietario_id é um parâmetro permitido.
    params.require(:veiculo).permit(:placa, :renavam, :proprietario_id)
  end
end
