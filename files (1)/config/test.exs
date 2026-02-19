import Config

config :phoenix_chess, PhoenixChessWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "test_secret_key_base_do_not_use_in_production",
  server: false

config :phoenix_chess, PhoenixChess.Repo,
  database: "phoenix_chess_test",
  hostname: "localhost",
  pool: Ecto.Adapters.SQL.Sandbox

config :logger, level: :warning