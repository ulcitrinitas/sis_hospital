defmodule SisHosp.Repo.Migrations.CreateInternacao do
  use Ecto.Migration

  def change do
    create table(:internacao) do
      add :dt_entrada, :date

      timestamps(type: :utc_datetime)
    end
  end
end
