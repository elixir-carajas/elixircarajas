defmodule ElixircarajasWeb.EventController do
  use ElixircarajasWeb, :controller

  alias Elixircarajas.Conference
  alias Elixircarajas.Conference.Event

  action_fallback ElixircarajasWeb.FallbackController

  def index(conn, _params) do
    events = Conference.list_events()
    render(conn, :index, events: events)
  end

  def create(conn, %{"event" => event_params}) do
    with {:ok, %Event{} = event} <- Conference.create_event(event_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/events/#{event}")
      |> render(:show, event: event)
    end
  end

  def show(conn, %{"id" => id}) do
    event = Conference.get_event!(id)
    render(conn, :show, event: event)
  end

  def update(conn, %{"id" => id, "event" => event_params}) do
    event = Conference.get_event!(id)

    with {:ok, %Event{} = event} <- Conference.update_event(event, event_params) do
      render(conn, :show, event: event)
    end
  end

  def delete(conn, %{"id" => id}) do
    event = Conference.get_event!(id)

    with {:ok, %Event{}} <- Conference.delete_event(event) do
      send_resp(conn, :no_content, "")
    end
  end
end
