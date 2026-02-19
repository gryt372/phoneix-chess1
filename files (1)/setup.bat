@echo off
echo Setting up Phoenix Chess...

REM Install dependencies
mix deps.get

REM Create and migrate database
mix ecto.create
mix ecto.migrate

REM Seed database with sample data
mix run priv/repo/seeds.exs

echo Setup complete! Run 'mix phx.server' to start the application.