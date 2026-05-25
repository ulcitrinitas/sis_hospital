defmodule SisHosp.Repo.Migrations.CreateProntuario do
  use Ecto.Migration

  def change do
    create table(:prontuario) do
      add :dt_registro, :date
      add :descricao, :text
      add :tipo, :string

      timestamps(type: :utc_datetime)
    end
  end
end
