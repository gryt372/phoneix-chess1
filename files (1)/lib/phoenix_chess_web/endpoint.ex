defmodule PhoenixChessWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :phoenix_chess

  @session_options [
    store: :cookie,
    key: "_phoenix_chess_key",
    signing_salt: "your_signing_salt_here",
    same_site: "Lax"
  ]

  socket "/live", Phoenix.LiveView.Socket,
    websocket: [connect_info: [session: @session_options]],
    longpoll: [connect_info: [session: @session_options]]

  socket "/socket", PhoenixChessWeb.GameSocket,
    websocket: true,
    longpoll: false

  plug Plug.Static,
    at: "/",
    from: :phoenix_chess,
    gzip: false,
    only: PhoenixChessWeb.static_paths()

  if code_reloading? do
    socket "/phoenix/live_reload/socket", Phoenix.LiveReloader.Socket
    plug Phoenix.LiveReloader
    plug Phoenix.CodeReloader
    plug Phoenix.Ecto.CheckRepoStatus, otp_app: :phoenix_chess
  end

  plug Phoenix.LiveDashboard.RequestLogger,
    param_key: "request_logger",
    cookie_key: "request_logger"

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug PhoenixChessWeb.Router
end