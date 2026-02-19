defmodule PhoenixChess.Repo.Migrations.CreatePuzzles do
  use Ecto.Migration

  def change do
    create table(:puzzles) do
      add :fen, :string, null: false
      add :moves, {:array, :string}, default: []
      add :solution, {:array, :string}, null: false
      add :difficulty, :string, default: "easy"
      add :rating, :integer, default: 1200
      add :themes, {:array, :string}, default: []
      add :title, :string

      timestamps()
    end

    create index(:puzzles, [:difficulty])
    create index(:puzzles, [:rating])
  end
end