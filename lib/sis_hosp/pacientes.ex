defmodule SisHosp.Pacientes do
  use Ecto.Schema
  import Ecto.Changeset

  schema "paciente" do
    field :nome, :string
    field :cpf, :string
    field :dt_nascimento, :date
    field :tipo_sanguineo, :string
    field :alergias, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(pacientes, attrs) do
    pacientes
    |> cast(attrs, [:nome, :cpf, :dt_nascimento, :tipo_sanguineo, :alergias])
    |> validate_required([:nome, :cpf, :dt_nascimento, :tipo_sanguineo, :alergias])
  end
end
