defmodule PortfolioWeb.Layouts do
  @moduledoc """
  Shared chrome for every page: sticky navigation, flash messages and footer.
  """

  use PortfolioWeb, :html

  embed_templates "layouts/*"

  @doc """
  Wraps every page with the site navigation and footer.
  """
  attr :flash, :map, default: %{}, doc: "the Phoenix flash map"
  attr :page, :atom, default: nil, doc: "the active page, used to highlight navigation"
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="site-header">
      <nav class="nav" aria-label="Primary navigation">
        <a href={~p"/"} class="brand" aria-label="SifunaCodex home">
          <img src={~p"/images/sifunacodex-logo.jpg"} alt="" class="brand-logo" />
          <span class="brand-text">sifuna<span>.codex</span></span>
        </a>

        <input class="nav-toggle" type="checkbox" id="nav-toggle" aria-label="Toggle navigation" />
        <label class="menu-button" for="nav-toggle" aria-label="Open navigation menu">
          <span aria-hidden="true"></span>
        </label>

        <div class="nav-links">
          <a href={~p"/"} class={["nav-link", @page == :home && "active"]}>Home</a>
          <a href={~p"/about"} class={["nav-link", @page == :about && "active"]}>About</a>
          <a href={~p"/projects"} class={["nav-link", @page == :projects && "active"]}>Systems</a>
          <a href={~p"/services"} class={["nav-link", @page == :services && "active"]}>Services</a>
          <a href={~p"/contact"} class="nav-cta">Let's talk ↗</a>
        </div>
      </nav>
    </header>

    <%= if message = Phoenix.Flash.get(@flash, :info) do %>
      <div class="flash" role="status">{message}</div>
    <% end %>

    <%= if message = Phoenix.Flash.get(@flash, :error) do %>
      <div class="flash" role="alert">{message}</div>
    <% end %>

    {render_slot(@inner_block)}

    <footer class="site-footer">
      <div class="container footer-inner">
        <div>
          <a href={~p"/"} class="brand">
            <img src={~p"/images/sifunacodex-logo.jpg"} alt="" class="brand-logo" />
            <span class="brand-text">sifuna<span>.codex</span></span>
          </a>
          <p class="footer-meta">Break. Secure. Repeat. — Nairobi, Kenya · Remote worldwide.</p>
        </div>

        <div class="footer-links">
          <a href="https://sifunacodex.top" target="_blank" rel="noopener">Website</a>
          <a href="https://github.com/aasz253" target="_blank" rel="noopener">GitHub</a>
          <a href="https://www.linkedin.com/in/sifuna-codex-3238203b4" target="_blank" rel="noopener">LinkedIn</a>
          <a href="mailto:antonysifuna07@gmail.com">Email</a>
        </div>
      </div>
    </footer>
    """
  end
end
