defmodule OcrBrandTelegramBot.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      OcrBrandTelegramBotWeb.Telemetry,
      OcrBrandTelegramBot.Repo,
      {DNSCluster, query: Application.get_env(:ocr_brand_telegram_bot, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: OcrBrandTelegramBot.PubSub},
      # Start a worker by calling: OcrBrandTelegramBot.Worker.start_link(arg)
      # {OcrBrandTelegramBot.Worker, arg},
      # Start to serve requests, typically the last entry
      OcrBrandTelegramBotWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: OcrBrandTelegramBot.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    OcrBrandTelegramBotWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
