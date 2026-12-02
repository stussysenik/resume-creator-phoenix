defmodule ResumeCreator.Repo.Migrations.AddCvSectionsToResumes do
  use Ecto.Migration

  def change do
    alter table(:resumes) do
      add :template, :string, null: false, default: "resume"
      add :projects, :text
      add :leadership, :text
      add :research, :text
      add :teaching, :text
      add :publications, :text
      add :presentations, :text
      add :awards, :text
      add :certifications, :text
      add :languages, :text
      add :interests, :text
      add :references, :text
    end
  end
end
