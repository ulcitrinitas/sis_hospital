defmodule SisHosp.Internacoes do
  use Ecto.Schema
  import Ecto.Changeset

  schema "internacao" do
    field :dt_entrada, :date
    belongs_to :pacientes, SisHosp.Pacientes
    belongs_to :medicos, SisHosp.Medicos
    belongs_to :leitos, SisHosp.Leitos

    has_many :prontuarios, SisHospital.Prontuario

    timestamps(type: :utc_datetime)
  end

  @required_fields ~w(dt_entrada paciente_id medico_id leito_id)a

  @doc false
  def changeset(internacoes, attrs) do
    internacoes
    |> cast(attrs, @required_fields)
    |> validate_required(@required_fields)
    |> assoc_constraint(:paciente)
    |> assoc_constraint(:medico)
    |> assoc_constraint(:leito)
  end
end
