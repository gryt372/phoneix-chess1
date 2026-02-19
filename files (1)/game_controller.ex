defmodule PhoenixChessWeb.GameController do
  use PhoenixChessWeb, :controller

  alias PhoenixChess.Games

  def show(conn, %{"id" => game_id}) do
    case Games.get_game_by_game_id(game_id) do
      nil ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Game not found"})

      game ->
        render(conn, "show.html", game: game)
    end
  end

  def active_games(conn, _params) do
    games = Games.list_active_games()
    json(conn, %{games: games})
  end
end