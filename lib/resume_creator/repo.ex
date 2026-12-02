defmodule ResumeCreator.Repo do
  use Ecto.Repo,
    otp_app: :resume_creator,
    adapter: Ecto.Adapters.SQLite3
end
