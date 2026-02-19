# Script for populating the database with sample puzzles

alias PhoenixChess.Puzzles
alias PhoenixChess.Repo

# Sample chess puzzles
puzzles = [
  %{
    fen: "r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq - 2 3",
    solution: ["Nxe5"],
    difficulty: "easy",
    rating: 800,
    themes: ["fork", "knight_fork"],
    title: "Knight Fork"
  },
  %{
    fen: "rnbqkbnr/ppp2ppp/3p4/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq - 0 3",
    solution: ["Bb5+"],
    difficulty: "easy",
    rating: 900,
    themes: ["pin", "bishop_pin"],
    title: "Bishop Pin"
  },
  %{
    fen: "r1bqk2r/pppp1ppp/2n2n2/2b1p3/2B1P3/3P1N2/PPP2PPP/RNBQK2R w KQkq - 4 5",
    solution: ["Bxf7+", "Kxf7", "Nxe5+"],
    difficulty: "medium",
    rating: 1400,
    themes: ["sacrifice", "discovered_attack"],
    title: "Fried Liver Attack"
  }
]

Enum.each(puzzles, fn puzzle_attrs ->
  Puzzles.create_puzzle(puzzle_attrs)
end)

IO.puts("Sample puzzles inserted!")