defmodule Elixircarajas.ConferenceFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Elixircarajas.Conference` context.
  """

  @doc """
  Generate a event.
  """
  def event_fixture(attrs \\ %{}) do
    {:ok, event} =
      attrs
      |> Enum.into(%{
        description: "some description",
        local: "some local",
        title: "some title"
      })
      |> Elixircarajas.Conference.create_event()

    event
  end
end
