defmodule ResumeCreatorWeb.ResumeLive do
  use ResumeCreatorWeb, :live_view

  alias ResumeCreator.Resumes

  @impl true
  def mount(_params, _session, socket) do
    resume = Resumes.get_or_create_resume!()
    changeset = Resumes.change_resume(resume)

    {:ok,
     socket
     |> assign(:resume, resume)
     |> assign(:saved_at, nil)
     |> assign(:form, to_form(changeset))}
  end

  @impl true
  def handle_event("validate", %{"resume" => params}, socket) do
    changeset =
      socket.assigns.resume
      |> Resumes.change_resume(params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, :form, to_form(changeset))}
  end

  def handle_event("save", %{"resume" => params}, socket) do
    case Resumes.save_resume(socket.assigns.resume, params) do
      {:ok, resume} ->
        {:noreply,
         socket
         |> assign(:resume, resume)
         |> assign(:saved_at, Time.utc_now() |> Time.truncate(:second))
         |> assign(:form, to_form(Resumes.change_resume(resume)))
         |> put_flash(:info, "Resume saved")}

      {:error, changeset} ->
        {:noreply, assign(socket, :form, to_form(changeset))}
    end
  end

  def handle_event("print", _params, socket) do
    {:noreply, push_event(socket, "print", %{})}
  end

  @impl true
  def render(assigns) do
    assigns = assign(assigns, :template, template(assigns.form))

    ~H"""
    <Layouts.app flash={@flash}>
      <div id="resume-app" class="rc-shell" phx-hook=".Print">
        <header class="rc-topbar no-print">
          <div>
            <p class="rc-kicker">Resume Creator</p>
            <h1 class="rc-title">Constrained, calm CV editor</h1>
            <p class="rc-sub">Harvard/Yale-informed sections. Save locally. Export by print.</p>
          </div>
          <div class="rc-topbar-actions">
            <p :if={@saved_at} class="rc-saved">
              Saved {Calendar.strftime(@saved_at, "%H:%M:%S UTC")}
            </p>
            <button type="button" class="rc-btn rc-btn-ghost" phx-click="print">Export PDF</button>
          </div>
        </header>

        <div class="rc-grid">
          <section class="rc-panel no-print" aria-label="Editor">
            <div class="rc-panel-head">
              <h2>Editor</h2>
              <p>Rows, not boxes. Choose Resume or CV template.</p>
            </div>

            <.form
              for={@form}
              id="resume-form"
              phx-change="validate"
              phx-submit="save"
              class="rc-form"
            >
              <div class="rc-row">
                <.input
                  field={@form[:template]}
                  type="select"
                  label="Template"
                  options={[{"Resume", "resume"}, {"CV", "cv"}]}
                  class="rc-input"
                />
                <div class="rc-template-note">
                  <p class="rc-label">Template focus</p>
                  <p class="rc-hint">
                    {if @template == "cv",
                      do: "Academic CV: full history, publications, teaching, research, references.",
                      else: "Resume: concise, tailored, impact-focused, usually one page."}
                  </p>
                </div>
              </div>

              <div class="rc-row">
                <.input field={@form[:full_name]} label="Full name" class="rc-input" />
                <.input field={@form[:headline]} label="Headline / title" class="rc-input" />
              </div>
              <div class="rc-row">
                <.input field={@form[:email]} label="Email" type="email" class="rc-input" />
                <.input field={@form[:phone]} label="Phone" class="rc-input" />
              </div>
              <div class="rc-row">
                <.input field={@form[:location]} label="Location" class="rc-input" />
                <.input field={@form[:website]} label="Website / LinkedIn" class="rc-input" />
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:summary]}
                  label="Summary / profile"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
                <p class="rc-hint">
                  Optional. Resume: 1-3 lines tailored to role. CV: brief research/profile as needed.
                </p>
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:education]}
                  label="Education"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
                <p class="rc-hint">
                  Degree, institution, location, dates, thesis/advisor/honors/coursework when relevant.
                </p>
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:experience]}
                  label="Experience"
                  type="textarea"
                  rows="7"
                  class="rc-input rc-textarea"
                />
                <p class="rc-hint">
                  Role, organization, location, dates. Use action verbs and quantified results.
                </p>
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:projects]}
                  label="Projects"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:leadership]}
                  label="Leadership / activities / service"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
              </div>

              <div :if={@template == "cv"} class="rc-row rc-row-stack">
                <.input
                  field={@form[:research]}
                  label="Research experience"
                  type="textarea"
                  rows="5"
                  class="rc-input rc-textarea"
                />
              </div>

              <div :if={@template == "cv"} class="rc-row rc-row-stack">
                <.input
                  field={@form[:teaching]}
                  label="Teaching experience"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
              </div>

              <div :if={@template == "cv"} class="rc-row rc-row-stack">
                <.input
                  field={@form[:publications]}
                  label="Publications"
                  type="textarea"
                  rows="5"
                  class="rc-input rc-textarea"
                />
                <p class="rc-hint">
                  Reverse chronological. Follow your field citation style; include DOI/PMID when relevant.
                </p>
              </div>

              <div :if={@template == "cv"} class="rc-row rc-row-stack">
                <.input
                  field={@form[:presentations]}
                  label="Presentations / talks"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:awards]}
                  label="Awards / honors / grants / fellowships"
                  type="textarea"
                  rows="4"
                  class="rc-input rc-textarea"
                />
              </div>

              <div class="rc-row rc-row-stack">
                <.input
                  field={@form[:skills]}
                  label="Skills"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
                <p class="rc-hint">
                  Technical, lab, software, methods; be specific and honest about level.
                </p>
              </div>

              <div class="rc-row">
                <.input
                  field={@form[:certifications]}
                  label="Certifications / training"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
                <.input
                  field={@form[:languages]}
                  label="Languages"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
              </div>

              <div class="rc-row">
                <.input
                  field={@form[:interests]}
                  label="Interests"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
                <.input
                  field={@form[:references]}
                  label="References"
                  type="textarea"
                  rows="3"
                  class="rc-input rc-textarea"
                />
              </div>

              <div class="rc-form-footer">
                <p class="rc-hint">
                  Saved locally in SQLite. No personal pronouns in exported content.
                </p>
                <button type="submit" class="rc-btn rc-btn-primary">Save resume</button>
              </div>
            </.form>
          </section>

          <section class="rc-panel rc-preview" aria-label="Preview">
            <div class="rc-panel-head no-print">
              <h2>Preview</h2>
              <p>{if @template == "cv", do: "Academic CV layout.", else: "Concise resume layout."}</p>
            </div>

            <article id="resume-preview" class={"rc-doc rc-doc-#{@template}"}>
              <header class="rc-doc-head">
                <p class="rc-doc-name">{@form[:full_name].value}</p>
                <p :if={present?(@form[:headline].value)} class="rc-doc-headline">
                  {@form[:headline].value}
                </p>
                <p class="rc-doc-contact">
                  {[
                    @form[:email].value,
                    @form[:phone].value,
                    @form[:location].value,
                    @form[:website].value
                  ]
                  |> Enum.filter(&present?/1)
                  |> Enum.join(" · ")}
                </p>
              </header>

              <.doc_section :if={present?(@form[:summary].value)} title="Profile">
                <p>{@form[:summary].value}</p>
              </.doc_section>

              <.doc_section :if={present?(@form[:education].value)} title="Education">
                <div class="rc-doc-block">{render_lines(@form[:education].value)}</div>
              </.doc_section>

              <.doc_section
                :if={@template == "cv" and present?(@form[:research].value)}
                title="Research Experience"
              >
                <div class="rc-doc-block">{render_lines(@form[:research].value)}</div>
              </.doc_section>

              <.doc_section
                :if={@template == "cv" and present?(@form[:teaching].value)}
                title="Teaching Experience"
              >
                <div class="rc-doc-block">{render_lines(@form[:teaching].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:experience].value)} title="Experience">
                <div class="rc-doc-block">{render_lines(@form[:experience].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:projects].value)} title="Projects">
                <div class="rc-doc-block">{render_lines(@form[:projects].value)}</div>
              </.doc_section>

              <.doc_section
                :if={present?(@form[:leadership].value)}
                title={
                  if @template == "cv",
                    do: "Leadership and Service",
                    else: "Leadership and Activities"
                }
              >
                <div class="rc-doc-block">{render_lines(@form[:leadership].value)}</div>
              </.doc_section>

              <.doc_section
                :if={@template == "cv" and present?(@form[:publications].value)}
                title="Publications"
              >
                <div class="rc-doc-block">{render_lines(@form[:publications].value)}</div>
              </.doc_section>

              <.doc_section
                :if={@template == "cv" and present?(@form[:presentations].value)}
                title="Presentations"
              >
                <div class="rc-doc-block">{render_lines(@form[:presentations].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:awards].value)} title="Awards, Honors, and Grants">
                <div class="rc-doc-block">{render_lines(@form[:awards].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:skills].value)} title="Skills">
                <div class="rc-doc-block">{render_lines(@form[:skills].value)}</div>
              </.doc_section>

              <.doc_section
                :if={present?(@form[:certifications].value)}
                title="Certifications and Training"
              >
                <div class="rc-doc-block">{render_lines(@form[:certifications].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:languages].value)} title="Languages">
                <div class="rc-doc-block">{render_lines(@form[:languages].value)}</div>
              </.doc_section>

              <.doc_section :if={present?(@form[:interests].value)} title="Interests">
                <div class="rc-doc-block">{render_lines(@form[:interests].value)}</div>
              </.doc_section>

              <.doc_section
                :if={@template == "cv" and present?(@form[:references].value)}
                title="References"
              >
                <div class="rc-doc-block">{render_lines(@form[:references].value)}</div>
              </.doc_section>
            </article>
          </section>
        </div>
      </div>

      <script :type={Phoenix.LiveView.ColocatedHook} name=".Print">
        export default {
          mounted() {
            this.handleEvent("print", () => window.print())
          }
        }
      </script>
    </Layouts.app>
    """
  end

  attr :title, :string, required: true
  slot :inner_block, required: true

  defp doc_section(assigns) do
    ~H"""
    <section class="rc-doc-section">
      <h3>{@title}</h3>
      {render_slot(@inner_block)}
    </section>
    """
  end

  defp template(form) do
    case form[:template].value do
      "cv" -> "cv"
      _ -> "resume"
    end
  end

  defp present?(value), do: value |> to_string() |> String.trim() != ""

  defp render_lines(value) do
    value
    |> to_string()
    |> String.split("\n")
    |> Enum.map(&String.trim_trailing/1)
    |> Enum.intersperse(Phoenix.HTML.raw("<br/>"))
  end
end
