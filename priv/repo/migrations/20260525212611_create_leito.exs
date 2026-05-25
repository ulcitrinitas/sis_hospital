defmodule SisHosp.Repo.Migrations.CreateLeito do
  use Ecto.Migration

  def change do
    create table(:leito) do
      add :numero, :string
      add :ala, :string
      add :tipo, :string
      add :status, :string

      timestamps(type: :utc_datetime)
    end
  end
end
