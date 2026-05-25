defmodule SisHosp.Repo do
  use Ecto.Repo,
    otp_app: :sis_hosp,
    adapter: Ecto.Adapters.Postgres
end
