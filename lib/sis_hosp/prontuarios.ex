defmodule SisHosp.Prontuarios do
  use Ecto.Schema
  import Ecto.Changeset

  schema "prontuario" do
    field :dt_registro, :date
    field :descricao, :string
    field :tipo, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(prontuarios, attrs) do
    prontuarios
    |> cast(attrs, [:dt_registro, :descricao, :tipo])
    |> validate_required([:dt_registro, :descricao, :tipo])
  end
end
