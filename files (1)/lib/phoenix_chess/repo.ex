defmodule PhoenixChess.Repo do
  use Ecto.Repo,
    otp_app: :phoenix_chess,
    adapter: Ecto.Adapters.Postgres
end