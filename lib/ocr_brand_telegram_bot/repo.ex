defmodule OcrBrandTelegramBot.Repo do
  use Ecto.Repo,
    otp_app: :ocr_brand_telegram_bot,
    adapter: Ecto.Adapters.Postgres
end
