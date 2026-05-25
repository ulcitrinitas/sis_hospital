defmodule SisHosp.Repo.Migrations.CreateLeito do
  use Ecto.Migration

  def change do
    create table(:leito) do
      add :numero, :string, size: 10, null: false
      add :ala, :string, size: 40, null: false
      add :tipo, :string, size: 20, null: false
      add :status, :string, size: 20, null: false

      timestamps(type: :utc_datetime)
    end
  end
end
