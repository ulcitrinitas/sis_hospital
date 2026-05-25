defmodule SisHosp.Prontuarios do
  use Ecto.Schema
  import Ecto.Changeset

  schema "prontuario" do
    field :dt_registro, :date
    field :descricao, :string
    field :tipo, :string

    belongs_to :internacao, SisHospital.Internacao
    belongs_to :medico, SisHospital.Medico

    timestamps(type: :utc_datetime)
  end

    @required_fields ~w(dt_registro descricao tipo internacao_id medico_id)a

  @doc false
  def changeset(prontuarios, attrs) do
    prontuarios
    |> cast(attrs, @required_fields)
    |> validate_required(@required_fields)
    |> validate_length(:tipo, max: 30)
    |> assoc_constraint(:internacao)
    |> assoc_constraint(:medico)
  end
end
