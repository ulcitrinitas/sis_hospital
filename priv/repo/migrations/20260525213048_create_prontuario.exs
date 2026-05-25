defmodule SisHosp.Repo.Migrations.CreateProntuario do
  use Ecto.Migration

  def change do
    create table(:prontuario) do
      add :dt_registro, :naive_datetime, null: false
      add :descricao, :text, null: false
      add :tipo, :string, size: 30, null: false
      add :internacao_id, references(:internacoes, on_delete: :restrict), null: false
      add :medico_id, references(:medico, on_delete: :restrict), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:prontuarios, [:internacao_id])
    create index(:prontuarios, [:medico_id])

  end
end
