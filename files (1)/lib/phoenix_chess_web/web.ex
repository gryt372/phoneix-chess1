defmodule PhoenixChessWeb do
  def controller do
    quote do
      use Phoenix.Controller, namespace: PhoenixChessWeb
      import Plug.Conn
      import PhoenixChessWeb.Gettext
      alias PhoenixChessWeb.Router.Helpers, as: Routes
    end
  end

  def view do
    quote do
      use Phoenix.View,
        root: "lib/phoenix_chess_web/templates",
        namespace: PhoenixChessWeb

      use Phoenix.HTML
      import Phoenix.Controller,
        only: [get_flash: 1, get_flash: 2, view_module: 1, view_template: 1]

      unquote(view_helpers())
    end
  end

  def channel do
    quote do
      use Phoenix.Channel
      import PhoenixChessWeb.Gettext
    end
  end

  def router do
    quote do
      use Phoenix.Router
      import Plug.Conn
      import Phoenix.Controller
      import Phoenix.LiveView.Router
    end
  end

  def verified_routes do
    quote do
      use Phoenix.VerifiedRoutes,
        endpoint: PhoenixChessWeb.Endpoint,
        router: PhoenixChessWeb.Router,
        statics: PhoenixChessWeb.static_paths()
    end
  end

  def live_view do
    quote do
      use Phoenix.LiveView,
        layout: {PhoenixChessWeb.LayoutView, :root}

      unquote(html_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent
      unquote(html_helpers())
    end
  end

  def component do
    quote do
      use Phoenix.Component
      unquote(html_helpers())
    end
  end

  defp html_helpers do
    quote do
      import Phoenix.HTML
      import Phoenix.HTML.Form
      import Phoenix.Component
      import PhoenixChessWeb.Gettext
      alias Phoenix.LiveView.JS
    end
  end

  defp view_helpers do
    quote do
      import Phoenix.HTML
      import Phoenix.View
      import PhoenixChessWeb.ErrorHelpers
      import PhoenixChessWeb.Gettext
      alias Phoenix.LiveView.JS
    end
  end

  @doc """
  When used, dispatch to the appropriate controller/view/etc.
  """
  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end

  def static_paths, do: ~w(css js)
end
end