defmodule ResumeCreatorWeb.ResumeLiveTest do
  use ResumeCreatorWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders resume editor", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    assert has_element?(view, "h1", "Constrained, calm CV editor")
    assert has_element?(view, "#resume-form")
    assert has_element?(view, "button", "Save resume")
    assert has_element?(view, "#resume-preview")
    assert has_element?(view, "option", "CV")
  end

  test "saves resume", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    view
    |> form("#resume-form", resume: %{full_name: "Taylor Reed", headline: "Engineer"})
    |> render_submit()

    assert has_element?(view, "#resume-preview", "Taylor Reed")
    assert render(view) =~ "Resume saved"
  end

  test "switches to cv template", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    view
    |> form("#resume-form", resume: %{template: "cv"})
    |> render_change()

    view
    |> form("#resume-form", resume: %{publications: "Paper A, 2026"})
    |> render_change()

    assert has_element?(view, "#resume-preview h3", "Publications")
    assert has_element?(view, "#resume-preview", "Paper A, 2026")
  end
end
