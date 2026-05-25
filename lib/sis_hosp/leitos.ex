defmodule SisHosp.Leitos do
  use Ecto.Schema
  import Ecto.Changeset

  schema "leito" do
    field :numero, :string
    field :ala, :string
    field :tipo, :string
    field :status, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(leitos, attrs) do
    leitos
    |> cast(attrs, [:numero, :ala, :tipo, :status])
    |> validate_required([:numero, :ala, :tipo, :status])
  end
end
