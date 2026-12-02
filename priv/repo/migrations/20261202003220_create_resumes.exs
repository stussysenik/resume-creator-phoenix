defmodule ResumeCreator.Repo.Migrations.CreateResumes do
  use Ecto.Migration

  def change do
    create table(:resumes) do
      add :full_name, :string, null: false
      add :headline, :string
      add :email, :string
      add :phone, :string
      add :location, :string
      add :website, :string
      add :summary, :text
      add :experience, :text
      add :education, :text
      add :skills, :text

      timestamps(type: :utc_datetime)
    end
  end
end
