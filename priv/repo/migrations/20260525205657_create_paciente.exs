defmodule SisHosp.Repo.Migrations.CreatePaciente do
  use Ecto.Migration

  def change do
    create table(:paciente) do
      add :nome, :string, size: 100, null: false
      add :cpf, :string, size: 11
      add :dt_nascimento, :date, null: false
      add :tipo_sanguineo, :string, size: 5
      add :alergias, :text

      timestamps(type: :utc_datetime)
    end
    create unique_index(:paciente, [:cpf])
  end
end
