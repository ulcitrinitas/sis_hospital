defmodule SisHosp.Repo.Migrations.CreateInternacao do
  use Ecto.Migration

  def change do
    create table(:internacao) do
      add :dt_entrada, :date
      add :paciente_id, references(:paciente, on_delete: :restrict), null: false
      add :medico_id, references(:medico, on_delete: :restrict), null: false
      add :leito_id, references(:leito, on_delete: :restrict), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:internacao, [:paciente_id])
    create index(:internacao, [:medico_id])
    create index(:internacao, [:leito_id])

  end
end
