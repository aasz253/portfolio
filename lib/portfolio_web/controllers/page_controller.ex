defmodule PortfolioWeb.PageController do
  use PortfolioWeb, :controller

  def home(conn, _params) do
    render(conn, :home, page_title: "Anthony Sifuna · AI DevSecOps Engineer")
  end

  def about(conn, _params) do
    render(conn, :about, page_title: "About · Anthony Sifuna")
  end

  def projects(conn, _params) do
    render(conn, :projects, page_title: "Systems & Case Studies · SifunaCodex")
  end

  def services(conn, _params) do
    render(conn, :services, page_title: "Services · DevSecOps, Security & AI")
  end

  def contact(conn, _params) do
    render(conn, :contact,
      page_title: "Contact · SifunaCodex",
      form: Phoenix.Component.to_form(%{}, as: :contact)
    )
  end

  def submit_contact(conn, %{"contact" => params}) when is_map(params) do
    errors = validate_contact(params)

    if errors == [] do
      conn
      |> put_flash(:info, "Message received. I'll get back to you within 1–2 business days.")
      |> redirect(to: ~p"/contact#contact-form")
    else
      conn
      |> put_status(:unprocessable_entity)
      |> render(:contact,
        page_title: "Contact · SifunaCodex",
        form: Phoenix.Component.to_form(params, as: :contact, errors: errors, action: :save)
      )
    end
  end

  def submit_contact(conn, _params), do: submit_contact(conn, %{"contact" => %{}})

  defp validate_contact(params) do
    required = [
      {:name, {"Please enter your name.", []}},
      {:email, {"Please enter a valid email address.", []}},
      {:message, {"Please describe your project.", []}}
    ]

    missing =
      Enum.reject(required, fn {field, _message} ->
        not blank?(Map.get(params, Atom.to_string(field)))
      end)

    email = Map.get(params, "email")

    if not blank?(email) and not String.contains?(to_string(email), "@") do
      missing ++ [{:email, {"Please enter a valid email address.", []}}]
    else
      missing
    end
  end

  defp blank?(nil), do: true
  defp blank?(value) when is_binary(value), do: String.trim(value) == ""
  defp blank?(_value), do: false
end
