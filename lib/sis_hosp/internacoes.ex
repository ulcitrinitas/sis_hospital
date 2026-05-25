defmodule SisHosp.Internacoes do
  use Ecto.Schema
  import Ecto.Changeset

  schema "internacao" do
    field :dt_entrada, :date

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(internacoes, attrs) do
    internacoes
    |> cast(attrs, [:dt_entrada])
    |> validate_required([:dt_entrada])
  end
end
