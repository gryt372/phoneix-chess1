# Phoenix Chess

A real-time multiplayer chess game built with Elixir Phoenix and featuring an AI opponent using minimax algorithm. Now includes Telegram Mini App support similar to Lichess.org.

## Features

- ♟️ **Full Chess Rules** - Complete implementation of standard chess rules
- 👥 **Multiplayer** - Real-time multiplayer using WebSockets
- 🤖 **AI Player** - Intelligent chess AI with configurable difficulty levels
- ♻️ **Move Validation** - Robust move validation including special moves
- 📊 **Game History** - Track all moves and game states
- 🎯 **Chess Puzzles** - Tactical puzzles to improve skills
- 📱 **Telegram Mini App** - Play directly in Telegram
- 🏆 **Leaderboards** - Compete with other players
- ⏱️ **Time Controls** - Multiple time formats (Bullet, Blitz, Rapid, Classical)

## Setup

### Prerequisites
- Elixir 1.14+
- Phoenix 1.7+
- PostgreSQL
- Telegram Bot Token (for mini app authentication)

### Installation

```bash
git clone <repository-url>
cd phoenix-chess
mix deps.get
mix ecto.setup
```

### Environment Variables

Create a `.env` file or set environment variables:

```bash
export TELEGRAM_BOT_TOKEN="your_bot_token_here"
export SECRET_KEY_BASE="your_secret_key_base"
export DATABASE_URL="postgresql://user:pass@localhost/phoenix_chess_dev"
```

### Running the Game

```bash
mix phx.server
```

The web app will be available at `http://localhost:4000`
The Telegram mini app at `http://localhost:4000/telegram`

## Telegram Mini App Setup

1. Create a Telegram bot and get the bot token
2. Set up a webhook or use ngrok for local development
3. Configure your Telegram mini app to point to your server
4. The app will handle Telegram authentication automatically

## Project Structure

- `lib/phoenix_chess/` - Core game logic
  - `board.ex` - Chess board and piece management
  - `game.ex` - Game state management
  - `move_validator.ex` - Move validation rules
  - `ai/` - AI engine implementation
  - `puzzles/` - Chess puzzle system

- `lib/phoenix_chess_web/` - Web interface
  - `channels/` - WebSocket channels for real-time play
  - `controllers/` - HTTP controllers
  - `templates/` - HTML templates

## Game Rules

Standard chess rules are implemented including:
- All piece movements
- Castling
- En passant
- Pawn promotion
- Check and checkmate detection
- Draw conditions (stalemate, threefold repetition, 50-move rule)

## API Endpoints

### Authentication
- `POST /api/auth/telegram` - Telegram login
- `POST /api/auth/logout` - Logout

### Games
- `GET /api/games/active` - List active games
- `GET /api/user/games` - User's game history

### Puzzles
- `GET /api/puzzles/random` - Get random puzzle
- `POST /api/puzzles/:id/solve` - Submit puzzle solution

### User
- `GET /api/user/profile` - User profile
- `GET /api/user/stats` - User statistics
- `GET /api/leaderboard` - Global leaderboard

The implementation follows standard FIDE chess rules:

- **Piece Movement** - All pieces move according to standard rules
- **Special Moves** - Castling, en passant, and pawn promotion
- **Game States** - Check, checkmate, stalemate detection
- **Turn-based** - Strict alternation between white and black

## AI Implementation

The AI uses minimax algorithm with alpha-beta pruning for efficient move selection:

1. **Evaluation Function** - Scores board positions based on:
   - Material count (pieces on board)
   - Position advantage (piece placement)
   - Control of center

2. **Difficulty Levels**:
   - Easy: Depth 2 search
   - Medium: Depth 3 search
   - Hard: Depth 4+ search

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Roadmap

- [ ] WebSocket channels for real-time multiplayer
- [ ] User authentication and profiles
- [ ] Game persistence to database
- [ ] ELO rating system
- [ ] Game replays and analysis
- [ ] Chat during games
- [ ] Move timer/clock

## License

MIT License - See LICENSE file for details

## Authors

- gryt372

---

**Happy Chess Playing! ♟️**