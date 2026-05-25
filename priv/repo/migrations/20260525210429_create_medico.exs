defmodule SisHosp.Repo.Migrations.CreateMedico do
  use Ecto.Migration

  def change do
    create table(:medico) do
      add :nome, :string
      add :crm, :string
      add :especialidade, :string

      timestamps(type: :utc_datetime)
    end
  end
end
