defmodule Elixircarajas.ConferenceTest do
  use Elixircarajas.DataCase

  alias Elixircarajas.Conference

  describe "events" do
    alias Elixircarajas.Conference.Event

    import Elixircarajas.ConferenceFixtures

    @invalid_attrs %{local: nil, description: nil, title: nil}

    test "list_events/0 returns all events" do
      event = event_fixture()
      assert Conference.list_events() == [event]
    end

    test "get_event!/1 returns the event with given id" do
      event = event_fixture()
      assert Conference.get_event!(event.id) == event
    end

    test "create_event/1 with valid data creates a event" do
      valid_attrs = %{local: "some local", description: "some description", title: "some title"}

      assert {:ok, %Event{} = event} = Conference.create_event(valid_attrs)
      assert event.local == "some local"
      assert event.description == "some description"
      assert event.title == "some title"
    end

    test "create_event/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Conference.create_event(@invalid_attrs)
    end

    test "update_event/2 with valid data updates the event" do
      event = event_fixture()
      update_attrs = %{local: "some updated local", description: "some updated description", title: "some updated title"}

      assert {:ok, %Event{} = event} = Conference.update_event(event, update_attrs)
      assert event.local == "some updated local"
      assert event.description == "some updated description"
      assert event.title == "some updated title"
    end

    test "update_event/2 with invalid data returns error changeset" do
      event = event_fixture()
      assert {:error, %Ecto.Changeset{}} = Conference.update_event(event, @invalid_attrs)
      assert event == Conference.get_event!(event.id)
    end

    test "delete_event/1 deletes the event" do
      event = event_fixture()
      assert {:ok, %Event{}} = Conference.delete_event(event)
      assert_raise Ecto.NoResultsError, fn -> Conference.get_event!(event.id) end
    end

    test "change_event/1 returns a event changeset" do
      event = event_fixture()
      assert %Ecto.Changeset{} = Conference.change_event(event)
    end
  end
end
