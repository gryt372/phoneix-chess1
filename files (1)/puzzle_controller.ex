defmodule PhoenixChessWeb.PuzzleController do
  use PhoenixChessWeb, :controller

  alias PhoenixChess.Puzzles

  def random(conn, %{"difficulty" => difficulty}) do
    puzzle = Puzzles.get_random_puzzle(difficulty)
    json(conn, %{puzzle: puzzle})
  end

  def random(conn, _params) do
    puzzle = Puzzles.get_random_puzzle()
    json(conn, %{puzzle: puzzle})
  end

  def solve(conn, %{"id" => id, "solution" => solution}) do
    puzzle = Puzzles.get_puzzle(id)
    if puzzle && puzzle.solution == solution do
      json(conn, %{success: true})
    else
      json(conn, %{success: false})
    end
  end
end