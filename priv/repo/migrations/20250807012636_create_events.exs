defmodule Elixircarajas.Repo.Migrations.CreateEvents do
  # mix phx.gen.live Conference Event events title:string description:text local:string
  use Ecto.Migration

  def change do
    create table(:events) do
      add :title, :string
      add :description, :text
      add :local, :string

      timestamps(type: :utc_datetime)
    end
  end
end
