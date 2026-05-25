defmodule SisHosp.Repo.Migrations.CreatePaciente do
  use Ecto.Migration

  def change do
    create table(:paciente) do
      add :nome, :string
      add :cpf, :string
      add :dt_nascimento, :date
      add :tipo_sanguineo, :string
      add :alergias, :text

      timestamps(type: :utc_datetime)
    end
  end
end
