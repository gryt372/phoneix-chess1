defmodule PhoenixChessWeb.PageController do
  use PhoenixChessWeb, :controller

  def index(conn, _params) do
    render(conn, "index.html")
  end

  def telegram(conn, _params) do
    render(conn, "telegram.html")
  end
end