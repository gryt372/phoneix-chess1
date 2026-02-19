defmodule PhoenixChess.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      PhoenixChessWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:phoenix_chess, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: PhoenixChess.PubSub},
      PhoenixChess.Repo,
      PhoenixChessWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: PhoenixChess.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    PhoenixChessWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end