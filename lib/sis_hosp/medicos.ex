defmodule SisHosp.Medicos do
  use Ecto.Schema
  import Ecto.Changeset

  schema "medico" do
    field :nome, :string
    field :crm, :string
    field :especialidade, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(medicos, attrs) do
    medicos
    |> cast(attrs, [:nome, :crm, :especialidade])
    |> validate_required([:nome, :crm, :especialidade])
  end
end
