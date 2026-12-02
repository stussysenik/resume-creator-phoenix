defmodule ResumeCreator.Resumes do
  import Ecto.Query, warn: false

  alias ResumeCreator.Repo
  alias ResumeCreator.Resumes.Resume

  @default_attrs %{
    template: "resume",
    full_name: "Alex North",
    headline: "Product Designer",
    email: "alex@example.com",
    phone: "+1 555 0100",
    location: "Stockholm, SE",
    website: "alexnorth.design",
    summary: "Designer focused on calm, precise interfaces and clear systems.",
    education:
      "BA Design · Lund University · 2015–2018\nGPA 3.8/4.0; Relevant coursework: Interaction Design, Research Methods",
    experience:
      "Senior Designer · North Studio · Stockholm, SE · 2022–Present\n- Led end-to-end product design for B2B tools used by 12,000+ users.\n- Built a component system that reduced UI inconsistencies by 30%.\n\nDesigner · Field Labs · Copenhagen, DK · 2019–2022\n- Conducted user research and shipped core workflow improvements.",
    projects:
      "Resume Creator · Personal Project · 2026\n- Built a minimal Phoenix LiveView CV editor with local SQLite persistence and print export.",
    leadership:
      "Design Mentor · Nordic Design Community · 2023–Present\n- Mentor early-career designers through portfolio reviews and workshops.",
    research: "",
    teaching: "",
    publications: "",
    presentations: "",
    awards: "Employee Design Award · North Studio · 2024",
    skills: "Product design, Design systems, Prototyping, User research, HTML/CSS, Figma",
    certifications: "Google UX Design Certificate · 2021",
    languages: "English (fluent), Swedish (professional)",
    interests: "Typography, hiking, public libraries",
    references: "Available upon request"
  }

  def get_or_create_resume! do
    case Repo.one(from r in Resume, order_by: [asc: r.id], limit: 1) do
      nil -> create_default_resume!()
      resume -> resume
    end
  end

  def create_default_resume! do
    %Resume{}
    |> Resume.changeset(@default_attrs)
    |> Repo.insert!()
  end

  def change_resume(%Resume{} = resume, attrs \\ %{}) do
    Resume.changeset(resume, attrs)
  end

  def save_resume(%Resume{} = resume, attrs) do
    resume
    |> Resume.changeset(attrs)
    |> Repo.update()
  end
end
