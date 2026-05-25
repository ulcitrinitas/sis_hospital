defmodule SisHosp.Medicos do
  use Ecto.Schema
  import Ecto.Changeset

  schema "medico" do
    field :nome, :string
    field :crm, :string
    field :especialidade, :string

    has_many :internacoes, SisHosp.Internacoes
    has_many :prontuarios, SisHosp.Prontuarios

    timestamps(type: :utc_datetime)
  end

  @required_fields ~w(nome crm)a
  @opt_fields ~w(especialidade)a

  @doc false
  def changeset(medicos, attrs) do
    medicos
    |> cast(attrs, @required_fields ++ @opt_fields)
    |> validate_required(@required_fields)
    |> validate_length(:nome, max: 100)
    |> validate_length(:especialidade, max: 60)
    |> validate_length(:crm, max: 20)
    |> unique_constraint(:crm)
  end
end
