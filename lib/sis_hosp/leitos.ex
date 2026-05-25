defmodule SisHosp.Leitos do
  use Ecto.Schema

  @status_values ~w(disponivel ocupado manutencao reservado)

  import Ecto.Changeset

  schema "leito" do
    field :numero, :string
    field :ala, :string
    field :tipo, :string
    field :status, :string

    has_many :internacoes, SisHosp.Internacoes

    timestamps(type: :utc_datetime)
  end

  @req_fields ~w(numero ala tipo status)a
  @doc false
  def changeset(leitos, attrs) do
    leitos
    |> cast(attrs, @req_fields)
    |> validate_required(@req_fields)
    |> validate_length(:numero, max: 10)
    |> validate_length(:ala, max: 40)
    |> validate_length(:tipo, max: 20)
    |> validate_inclusion(:status, @status_values)
  end
end
