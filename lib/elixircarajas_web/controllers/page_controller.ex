defmodule ElixircarajasWeb.PageController do
  use ElixircarajasWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
