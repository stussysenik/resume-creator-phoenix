defmodule ResumeCreator.Resumes.Resume do
  use Ecto.Schema
  import Ecto.Changeset

  @templates ~w(resume cv)

  schema "resumes" do
    field :template, :string, default: "resume"
    field :full_name, :string
    field :headline, :string
    field :email, :string
    field :phone, :string
    field :location, :string
    field :website, :string
    field :summary, :string
    field :education, :string
    field :experience, :string
    field :projects, :string
    field :leadership, :string
    field :research, :string
    field :teaching, :string
    field :publications, :string
    field :presentations, :string
    field :awards, :string
    field :skills, :string
    field :certifications, :string
    field :languages, :string
    field :interests, :string
    field :references, :string

    timestamps(type: :utc_datetime)
  end

  @fields [
    :template,
    :full_name,
    :headline,
    :email,
    :phone,
    :location,
    :website,
    :summary,
    :education,
    :experience,
    :projects,
    :leadership,
    :research,
    :teaching,
    :publications,
    :presentations,
    :awards,
    :skills,
    :certifications,
    :languages,
    :interests,
    :references
  ]

  def templates, do: @templates

  def changeset(resume, attrs) do
    resume
    |> cast(attrs, @fields)
    |> validate_required([:full_name, :template])
    |> validate_inclusion(:template, @templates)
    |> validate_length(:full_name, max: 120)
    |> validate_length(:headline, max: 160)
    |> validate_length(:summary, max: 6000)
  end
end
