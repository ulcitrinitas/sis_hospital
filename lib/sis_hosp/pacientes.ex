defmodule SisHosp.Pacientes do
  use Ecto.Schema
  import Ecto.Changeset

  schema "paciente" do
    field :nome, :string
    field :cpf, :string
    field :dt_nascimento, :date
    field :tipo_sanguineo, :string
    field :alergias, :string

    has_many :internacoes, SisHosp.Internacoes

    timestamps(type: :utc_datetime)
  end

  @required_fields ~w(nome, dt_nascimento)a
  @opt_fields ~w(cpf tipo_sanguineo alergias)a

  @spec changeset(any(), any()) :: none()
  @doc false
  def changeset(pacientes, attrs) do
    pacientes
    |> cast(attrs, @required_fields ++ @opt_fields)
    |> validate_required(@required_fields)
    |> validate_length(:nome, max: 100)
    |> validate_length(:cpf, max: 11)
    |> validate_length(:tipo_sanguineo, max: 5)
    |> unique_constraint(:cpf)
  end
end
