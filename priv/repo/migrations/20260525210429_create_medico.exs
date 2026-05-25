defmodule SisHosp.Repo.Migrations.CreateMedico do
  use Ecto.Migration

  def change do
    create table(:medico) do
      add :nome, :string, size: 100, null: false
      add :crm, :string, size: 20
      add :especialidade, :string, size: 60, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index([:medicos, [:crm]])

  end
end
