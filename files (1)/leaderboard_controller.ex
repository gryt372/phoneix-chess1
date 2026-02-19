defmodule PhoenixChessWeb.LeaderboardController do
  use PhoenixChessWeb, :controller

  alias PhoenixChess.Accounts

  def index(conn, _params) do
    leaderboard = Accounts.get_leaderboard()
    json(conn, %{leaderboard: leaderboard})
  end
end