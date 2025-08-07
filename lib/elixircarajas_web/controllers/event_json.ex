defmodule ElixircarajasWeb.EventJSON do
  alias Elixircarajas.Conference.Event

  @doc """
  Renders a list of posts.
  """
  def index(%{events: events}) do
    %{data: for(event <- events, do: data(event))}
  end

  @doc """
  Renders a single post.
  """
  def show(%{event: event}) do
    %{data: data(event)}
  end

  defp data(%Event{} = event) do
    %{
      id: event.id,
      title: event.title,
      description: event.description,
      local: event.local
    }
  end
end
