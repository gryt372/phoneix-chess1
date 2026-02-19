defmodule PhoenixChess.Puzzles do
  import Ecto.Query
  alias PhoenixChess.Repo
  alias PhoenixChess.Puzzles.Puzzle

  def get_puzzle(id), do: Repo.get(Puzzle, id)

  def get_random_puzzle(difficulty \\ "easy") do
    from(p in Puzzle,
      where: p.difficulty == ^difficulty,
      order_by: fragment("RANDOM()"),
      limit: 1
    )
    |> Repo.one()
  end

  def get_puzzles_by_rating(rating, limit \\ 10) do
    from(p in Puzzle,
      where: p.rating <= ^rating,
      order_by: [desc: p.rating],
      limit: ^limit
    )
    |> Repo.all()
  end

  def create_puzzle(attrs) do
    %Puzzle{}
    |> Puzzle.changeset(attrs)
    |> Repo.insert()
  end
end