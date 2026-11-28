defmodule PortfolioWeb.PageControllerTest do
  use PortfolioWeb.ConnCase

  test "GET / renders the portfolio landing page", %{conn: conn} do
    conn = get(conn, ~p"/")
    document = conn |> html_response(200) |> LazyHTML.from_fragment()

    assert Enum.count(LazyHTML.query_by_id(document, "home")) == 1
    assert Enum.count(LazyHTML.query_by_id(document, "pillars")) == 1
    assert Enum.count(LazyHTML.query_by_id(document, "featured")) == 1
  end

  test "GET /about renders the philosophy and experience", %{conn: conn} do
    conn = get(conn, ~p"/about")
    document = conn |> html_response(200) |> LazyHTML.from_fragment()

    assert Enum.count(LazyHTML.query_by_id(document, "about")) == 1
  end

  test "GET /projects renders filterable systems including client sites", %{conn: conn} do
    conn = get(conn, ~p"/projects")
    html = html_response(conn, 200)
    document = LazyHTML.from_fragment(html)

    assert Enum.count(LazyHTML.query_by_id(document, "systems")) == 1
    assert html =~ "asdo.co.ke"
    assert html =~ "theflavourlabhotelkakamega.com"
  end

  test "GET /services renders the service verticals", %{conn: conn} do
    conn = get(conn, ~p"/services")
    document = conn |> html_response(200) |> LazyHTML.from_fragment()

    assert Enum.count(LazyHTML.query_by_id(document, "services")) == 1
  end

  test "GET /contact renders the form and resume", %{conn: conn} do
    conn = get(conn, ~p"/contact")
    document = conn |> html_response(200) |> LazyHTML.from_fragment()

    assert Enum.count(LazyHTML.query_by_id(document, "contact-form")) == 1
    assert Enum.count(LazyHTML.query_by_id(document, "resume")) == 1
  end

  test "POST /contact accepts a complete enquiry", %{conn: conn} do
    conn =
      post(conn, ~p"/contact", %{
        "contact" => %{
          "name" => "Ada Lovelace",
          "email" => "ada@example.com",
          "scope" => "DevSecOps & CI/CD automation",
          "message" => "We need hardened pipelines."
        }
      })

    assert redirected_to(conn) == ~p"/contact#contact-form"
    assert Phoenix.Flash.get(conn.assigns.flash, :info) =~ "Message received"
  end

  test "POST /contact re-renders with errors for an incomplete enquiry", %{conn: conn} do
    conn = post(conn, ~p"/contact", %{"contact" => %{"name" => "", "email" => "nope"}})

    assert html_response(conn, 422) =~ "Please enter your name"
  end
end
