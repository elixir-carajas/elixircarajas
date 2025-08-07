defmodule ElixircarajasWeb.EventLive.Show do
  use ElixircarajasWeb, :live_view

  alias Elixircarajas.Conference

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Event {@event.id}
        <:subtitle>This is a event record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/events"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/events/#{@event}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit event
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Title">{@event.title}</:item>
        <:item title="Description">{@event.description}</:item>
        <:item title="Local">{@event.local}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Event")
     |> assign(:event, Conference.get_event!(id))}
  end
end
