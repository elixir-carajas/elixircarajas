defmodule ElixircarajasWeb.EventLive.Index do
  use ElixircarajasWeb, :live_view

  alias Elixircarajas.Conference

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <%!-- <pre><%= inspect assigns, pretty: true  %></pre> --%>
      <.header>
        Listing Events
        <:actions>
          <.button variant="primary" navigate={~p"/events/new"}>
            <.icon name="hero-plus" /> New Event
          </.button>
        </:actions>
      </.header>

      <.table
        id="events"
        rows={@streams.events}
        row_click={fn {_id, event} -> JS.navigate(~p"/events/#{event}") end}
      >
        <:col :let={{_id, event}} label="Title">{event.title}</:col>
        <:col :let={{_id, event}} label="Description">{event.description}</:col>
        <:col :let={{_id, event}} label="Local">{event.local}</:col>
        <:action :let={{_id, event}}>
          <div class="sr-only">
            <.link navigate={~p"/events/#{event}"}>Show</.link>
          </div>
          <.link navigate={~p"/events/#{event}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, event}}>
          <.link
            phx-click={JS.push("delete", value: %{id: event.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Events para o Leo")
     |> stream(:events, Conference.list_events())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    event = Conference.get_event!(id)
    {:ok, _} = Conference.delete_event(event)

    {:noreply, stream_delete(socket, :events, event)}
  end
end
