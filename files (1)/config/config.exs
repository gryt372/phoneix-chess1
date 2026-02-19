import Config

config :phoenix_chess,
  ecto_repos: [PhoenixChess.Repo]

config :phoenix_chess, PhoenixChessWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [
    formats: [html: PhoenixChessWeb.ErrorHTML, json: PhoenixChessWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: PhoenixChess.PubSub,
  live_view: [signing_salt: "your_live_view_salt_here"]

config :phoenix_chess, PhoenixChess.Repo,
  database: "phoenix_chess_dev",
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :phoenix, :plug_init_mode, :runtime

import_config "#{config_env()}.exs"