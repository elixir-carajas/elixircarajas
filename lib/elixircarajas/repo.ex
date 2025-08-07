defmodule Elixircarajas.Repo do
  use Ecto.Repo,
    otp_app: :elixircarajas,
    adapter: Ecto.Adapters.SQLite3
end
