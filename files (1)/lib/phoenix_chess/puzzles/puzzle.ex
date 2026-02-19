defmodule PhoenixChess.Puzzles.Puzzle do
  use Ecto.Schema
  import Ecto.Changeset

  schema "puzzles" do
    field :fen, :string
    field :moves, {:array, :string}
    field :solution, {:array, :string}
    field :difficulty, :string, default: "easy"  # easy, medium, hard
    field :rating, :integer, default: 1200
    field :themes, {:array, :string}, default: []
    field :title, :string

    timestamps()
  end

  def changeset(puzzle, attrs) do
    puzzle
    |> cast(attrs, [:fen, :moves, :solution, :difficulty, :rating, :themes, :title])
    |> validate_required([:fen, :solution])
    |> validate_inclusion(:difficulty, ["easy", "medium", "hard"])
  end
end