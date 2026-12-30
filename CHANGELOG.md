# Change Log
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [Unreleased]
### Added
- Site approval with a decision per site, accepted or rejected (CCE working group, wiki 74; ops plan P90): email
  `LOCAL_APPROVAL_REJECTED` (`default-local-approval-rejected.html`), messages of `ACCEPT_LOCAL_APPROVAL` and
  `REJECT_LOCAL_APPROVAL`; the emails and messages of the site approval say "accepted" instead of "uploaded". Needs a
  backend and UI with the decision
- Texts of the Documents tab set to today's texts (ops plan P72): "Request PDF" (`REQUEST_PDF_PANEL_TITLE`, the new
  card with the PDF of the request) and "Documents" (`OTHER_DOCUMENTS_PANEL_TITLE`); needs a UI with these variables
### Changed
- Dependency updates by Renovate (samply/dependency-bump, `samply-renovate.json5`) instead of Dependabot; `develop` is
  the default branch, so updates land there first (patch as a commit, minor and major as a pull request)

## [1.1.0] - 2026-12-03
### Added
- Colour of the missing-fields notice in the draft's Summary step: `blue` (preferred by DKTK):
  `FRONTEND_VARIABLES_MISSING_FIELDS_NOTICE_COLOR`; needs a UI with this variable
- Phase steps beside the Status tab for only the project manager admin, as before: `FRONTEND_VARIABLES_PHASE_STEPPER_PROJECT_ROLES`;
  needs a UI with this variable
- Phase names shown to the users, the same in every deployment (ops plan P69): "First approval" (internally
  REVIEW), "Central approval", "Site approval" (internally LOCAL_APPROVAL):
  `FRONTEND_VARIABLES_PROJECT_STATE_LABEL_<STATE>`; needs a UI with renamable texts
- Texts of the Status tab set to today's texts (`GLANCE_PANEL_TITLE`, `PHASE_LABEL`, `SITES_PANEL_TITLE`); button
  "Start site approval" (`START_LOCAL_APPROVAL_BUTTON_TEXT`)
- Local development: the group `dev-central-committee` gives the central approval committee role
  (`CENTRAL_APPROVAL_COMMITTEE_GROUPS` in `development/development.env`); needs a backend with the committee role
- Messages of the new action "Request changes" (`REQUEST_CHANGES_IN_APPROVAL` in `production/action-messages.json`);
  `BACK_TO_REVIEW` removed with the action it belonged to
- Email to the project manager admins when changes are requested (`PROJECT_BACK_TO_REVIEW`), with the message.
  No central approval committee in DKTK: no committee group, texts or emails
- Hot reload for local development (`development/development.env`, `SPRING_DEVTOOLS_*`): changes in
  `production/` restart the backend started from the IDE; needs a backend with `spring-boot-devtools`
- Release workflow: when a new version section of `CHANGELOG.md` reaches `main`, the tag `vX.Y.Z`, the GitHub
  release (notes = that section) and the version images are created automatically
- README: section "Roles" (Keycloak groups of each role)
- `DEPLOYMENT_ENVIRONMENT` (`PROD` by default, `TEST` on test servers; any other value stops the start):
  `setdefault <variable> <production default> [<test default>]` gives test servers their own defaults
- Bridgeheads per server: `production/generate_bridgeheads.sh` lists one line per site,
  `site|human-readable|production bridgehead|test bridgehead` (one line per bridgehead when a site has two in the
  same environment); a server offers the bridgeheads of its `DEPLOYMENT_ENVIRONMENT` (README
  "Bridgeheads"). Contacts are listed per site
- Site groups: `berlin-test` uses the group `berlin` (`BRIDGEHEADS_CONFIG_<ID>_GROUP`; needs a backend with site
  groups)
### Changed
- Action messages and emails (en + de) use the new phase names: "site approval" / "Standortgenehmigung" instead of
  "local approval" / "lokale Genehmigung", "first approval" / "Erstgenehmigung" instead of "review" / "Prüfung"
  (subject "Back in First Approval"); unchanged: the bridgehead admins' "local approval" for development
- The card of the central approval says that requesting changes sends the request back to the first approval, which
  it has to pass again
- Keycloak groups per site (serveros, to be merged together with this change; the user group is `researcher`, serveros
  `rename-teiler-user-to-researcher`):
  `/projects/dktk/sites/<group>/researcher` (bridgehead user, `BK_USER_GROUP_SUFFIX=/researcher`) and
  `/projects/dktk/sites/<group>/bridgehead-admin` (bridgehead admin) instead of `/projects/dktk/bridgeheads/<group>/user`
  and `/admin` (the PSP group is now `psp-admin`), so that a site can also have groups that are not about a
  bridgehead. Only servers that read Keycloak are affected; dktk-test still reads Authentik
- The Beam ids of the bridgeheads (`focus.`, `beam-file.`, `token-manager.<id>.<broker>`) use `BROKER_ID` of the
  server (serveros compose) instead of a fixed `broker.ccp-it.dktk.dkfz.de`, as in CCE: the broker is configured in
  one place. A server must set `BROKER_ID` (dktk-test does)
- Test researchers: `RESEARCHER_GROUPS` test default `/apps/dktk-test-explorer` (Keycloak app renamed from
  `dktk-dev-explorer`, serveros `dktk-test-app-names`). No effect on dktk-test while it reads Authentik
- Local development: the email texts in base64 (`EMAIL_CONTEXT_B64*`: signature, support contacts, request link)
  are those of `production/email/templates/` again (they still named the CCP team), with a comment to keep them
  in step
- The applicant's "back in review" email shows the requested changes (the message of "Request changes") instead of
  "the BioDataHub Team will contact you"
- Keycloak groups of the bridgeheads (VerbIS realm, serveros `bridgehead-groups-dktk-cce`):
  `/projects/dktk/bridgeheads/<group>/user` (bridgehead user, `BK_USER_GROUP_SUFFIX=/user`) and
  `/projects/dktk/bridgeheads/<group>/admin` (bridgehead admin), instead of `/projects/dktk/sites/<group>` and
  `/projects/dktk/sites/<group>/admin`. Needs a backend that gives the admin role to an admin group not matching the user
  pattern (project-manager CHANGELOG, Fixed "Bridgehead admin groups ...")
- Bridgeheads follow the Explorer (project-manager-ops `bridgeheads/dktk.md`): production berlin-test, bonn, dresden,
  essen, frankfurt, freiburg, hamburg, hannover, luebeck, mainz, mannheim, marburg, muenchen-lmu, muenchen-tum, ulm,
  wuerzburg; test the same without bonn and marburg, plus berlin, dktk-test, dktk-datashield-test and master.
  dresden-test and tuebingen are commented out (no longer offered); essen-test, goettingen, luebeck-test added
  commented out. Names of the Explorer: Berlin (OBDS) (berlin), Berlin (berlin-test), UKSH, München(LMU),
  München(TUM), DKTK-Test, DKTK Datashield Test. berlin-test sends the collection `lens-berlin-test`: needs the
  ccp-explorer release with that collection id
- Contacts are exported only for the bridgeheads the server offers
- Group defaults are Keycloak (VerbIS realm) paths, like in CCE: `PM_ADMIN_GROUPS=/projects/dktk/project-manager-admin`,
  site admins `/projects/dktk/sites/<bridgehead id>/admin`, site users `/projects/dktk/sites/<bridgehead id>`,
  `RESEARCHER_GROUPS` production `/apps/dktk-prod-explorer`, test `/apps/dktk-dev-explorer`. Needs the groups of the
  serveros realm
  model; a deployment still on Authentik must set the old group names explicitly
- Explanation of "Accept request" in review: request changes in the project manager instead of contacting the
  applicant directly; the German texts translate the English again (also the one for an archived request)
- German action texts (`production/action-messages.json`) translate the English again: many explanations were
  shortened or shared one text for different situations (script download, site authorization, final phase,
  finishing, assigning users, results URL)
- No central committee in DKTK: the Data Science Group is gone from the action texts (accept, archived request,
  start develop / final phase) and from the emails "request accepted" (creator, bridgehead admins: no committee
  meeting any more) and "new ethics vote"
### Fixed
- Emails to test accounts (`@test.dkfz.de`) go to the test SMTP server (`SPRING_MAIL_TEST_*`) by default
  (`TEST_EMAIL_DOMAINS=test.dkfz.de`, like CCE). dktk-test did not set it, so they went to the DKFZ mail server and
  bounced
- Services: the inactive `funding` form is no longer listed in the services' forms
  (`production/frontend/frontend-project-configs.json`). Inactive forms are not added to new requests, so no service
  matched and a selected service appeared unselected after going back. `funding` stays in `formTitleOrder` for the
  requests that already use it
### Configuration
- Production runs backend 1.1.0 (`backend-release` in the `Dockerfile`) and needs project-manager-ui 1.1.0 (`main`)
- Group defaults are Keycloak (VerbIS realm) paths: site researchers `/projects/dktk/sites/<site>/researcher`, site
  admins `/projects/dktk/sites/<site>/bridgehead-admin`, project manager admins `/projects/dktk/project-manager-admin`,
  researchers `/apps/dktk-prod-explorer` (test: `/apps/dktk-test-explorer`). The group entries above describe the
  steps on the way; these are the values of this release. A server that still reads Authentik must set the old
  names itself (`BK_*_GROUP_*`, `RESEARCHER_GROUPS`, `PM_ADMIN_GROUPS`; an empty `BK_USER_GROUP_SUFFIX` counts as
  unset, so set it with `SPRING_APPLICATION_JSON`)
- Every server must now set `BROKER_ID` (e.g. `broker.ccp-it.dktk.dkfz.de`); without it the Beam ids of the
  bridgeheads are wrong. Test servers set `DEPLOYMENT_ENVIRONMENT=TEST`
- DKTK servers on the migration day 2026-12-07: serveros `dktk-project-managers-keycloak` (the three VMs) and
  central-datashield-docker `feat/keycloak` (the old production server: Keycloak and `BROKER_ID`)

## [1.0.1] - 2026-11-21
### Security
- Backend `samply/project-manager:1.0.1`: the same backend, rebuilt on the patched JDK 25.0.5.1+2 (Java4Shell,
  CVE-2026-114938). Description: https://calif.io/java4shell/, OpenJDK advisory:
  https://openjdk.org/groups/vulnerability/advisories/2026-11-17

## [1.0.0] - 2026-10-16
### Added
- GitHub repository `samply/dktk-project-manager` (moved from GitLab; secrets removed from the history)
- GitHub Actions build with the samply `docker-ci.yml`: images `samply/dktk-project-manager:main` and `:develop` on
  Docker Hub, rebuilt every night
- Dependabot: pull request into `develop` for every new backend release
- README: branches and images, minimal docker compose
- LICENSE (Apache 2.0, as the other samply repositories)
### Changed
- `main` is built on a released backend (`samply/project-manager:1.0.0`), `develop` on `samply/project-manager:develop`
- New development database key in `development/development.env`
### Removed
- GitLab CI (`.gitlab-ci.yml`)
- `to-delete/`

## [0.0.1 - 2026-09-09]
### Added
- CHANGELOG
- Dockerfile
- Public documents
- Templates
- Bridgehead configuration
- Gitlab CI
- Action Explanations Config
- Project manager admin new project message
- New project accepted messages
- New votum message
- '<support-info/>' and '<team-signature/>' email context variables
- Invitation to a project message
- Bridgehead admin technical approval message
- Notification of Bridgehead admin authorization or revocation messages
- Notification regarding Acceptance, rejection or changes request of script messages
- Notification regarding Acceptance, rejection or changes request of final results messages
- Notification regarding Acceptance, rejection or changes request of final analysis results messages
- Authentication Script messages
- Project finished message
- New publication message
- '<project-view-link/>' project view url with format
- Project view link in all templates
- More space between Dear ... and the rest of the message
- Reject project message
- Blocking message in rejection email templates
- Query saved (and executed) in Teiler messages
- Title and description in project configuration
- Error message if a query is sent with an error
- Send error email if error while sending a query to bridgehead
- Mention to Exporter App for Teiler executions of the query
- Result templates
- Create send credentials and find send credentials templates
- Messages of email templates related to the results
- Action Explanations regarding the results
- Email template for NEW_VOTUM_FOR_ALL_BRIDGEHEADS
- Research Environment Link
- DB_ENCRYPTION_ALGORITHM variable
- Coder configuration
- APP_ID and APP_SECRET variables to coder templates
- Authentik configuration
- Sample Form
- Clinical Data Form
- Samples form the template
- Logos in samples form the template
- DataType in a sample template
- Form template metadata for samples
- Project form fields for samples
- Group fields in samples from the template
- Form config
- Development Environment
- Configurable localized display formats without database or form-value persistence changes
- Localized DATE values in generated form PDFs
- Samples as service in configuration
- Project and Forms configuration
- Output format and template id in samples config
- Data and Samples configuration
- Cohort, Samples and Project configuration
- Generate bridgeheads
- Query forms
- Form attachments for new projects in emails
- Final report emails
- Sequencing templates
- Assets
- DKTK logo configuration
- Multiple selected configurations
- Focus configuration for project feasibility queries
- ENABLE_FEASIBILITY feature toggle
- Feasibility mapping
- Form title canonical order
- Mailing blacklist file
- "Set default" function
- Cache config
- German translations for action explanations and user-action feedback messages
- Merge action message proposals into the action message configuration
- Success and error feedback messages for submitting a project
- FRONTEND_VARIABLES_SUMMARY_SPACING (compact or airy summary)
- FRONTEND_VARIABLES_FEASIBILITY_TABLE_WIDTH (compact, medium or full feasibility table)
- FRONTEND_VARIABLES_FEASIBILITY_TABLE_ALIGNMENT (standard, left or right feasibility values)

### Changed
- Replace Minus in bridgeheads
- Variable JWT_GROUPS_CLAIM
- <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
- Action Priorities
- Configurations as files
- Move frontend project configuration into `config/frontend` and update related paths
- Rename mail server property
- Messages in italic
- Action explanation for start final stage for project type export
- Accept project bridgehead only if the query-state is finished
- OpenId Client: project-manager-api
- Rename creator to applicant
- Upload script explanation only for DEVELOP and PILOT users
- Exporter cron expression every 30 seconds
- Rename project state CREATED and ACCEPTED as REVIEW and APPROVAL
- Docker VerbIS User for Gitlab CI
- NOT SELECTED configuration
- Rename the Action Explanations configuration to Action Messages
- PDF design
- Favicon as environment variable 
- Localized display-format configuration
- ENABLE_RESEARCH_ENVIRONMENT (was ENABLE_CODER) and ENABLE_DATASHIELD (was ENABLE_TOKEN_MANAGER); ENABLE_APP_REGISTER removed (app register is part of the research environment)
- Research environment and DataSHIELD disabled by default (they belong to the future demo-project-manager)
- Development: ENABLE_EXPORTER, ENABLE_FEASIBILITY and ENABLE_EMAILS = test (test implementations without Beam and SMTP; EMAILS_TEST_LOG=summary); README section "Optional modules"
- Removed the research environment and DataSHIELD configuration (both disabled here): CODER_*, APP_REGISTER_*, TOKEN_MANAGER_URL, MANAGE_TOKENS_CRON_EXPRESSION, production/coder/*.json. A working version for demo-project-manager: master-project-manager, commit 17579fd (branch feat/optional-modules, 2026-10-08, new variable names; with the old names ENABLE_CODER/ENABLE_TOKEN_MANAGER also on main, d738236)
- Removed variables the backend does not read: CODER_MEMBER_ID (only a placeholder inside CODER_CREATE_PATH), CODER_TEMPLATE_VERSION_ID, ENABLE_RSTUDIO_GROUP_MANAGER
- Optional modules are opt-in in the backend (unset = disabled): only the enabled modules are set (ENABLE_EXPORTER, ENABLE_FEASIBILITY, ENABLE_EMAILS); ENABLE_RESEARCH_ENVIRONMENT=false and ENABLE_DATASHIELD=false removed
- Form texts corrected after the review of 2026-10-07 (collaborator title, ethics status and upload texts, data protection confirmation, minimum tissue weight, plasma and breast milk descriptions, sequencing data formats, example of samples per subject, final periods), American spelling (feces, organization); German texts of the changed fields aligned
- American spelling in all texts (anonymized, acknowledgment, organization, centered); German form texts: titles of the ethics and funding forms, untranslated ethics status and conflict-of-interest options, data protection confirmation heading
- German texts for the request metadata (templates/metadata/request.json: request fields shown in the request view and the PDF); German PDF title "DATENANFRAGEFORMULAR", as the UI says "Datenanfrage"
- Project state APPROVAL renamed CENTRAL_APPROVAL (action messages); needs the backend with the same rename
- ENABLE_LOCAL_APPROVAL=true (production and development): local approval of each site after the central approval
- Development: example approval contacts per site (BRIDGEHEADS_CONFIG_<SITE>_APPROVALCONTACTS_<n>_NAME_EN|DE, _DESCRIPTION_EN|DE, _EMAILADDRESS); production: to be added per site
- Email templates of the local approval (EN): LOCAL_APPROVAL_STARTED (approval contacts with the form, creator, bridgehead admins), NEW_LOCAL_APPROVAL, NEW_LOCAL_APPROVAL_FINAL (bridgehead admin: export now), PROJECT_BACK_TO_REVIEW (creator)
- Action messages of the local approval: START_LOCAL_APPROVAL_STAGE, START_FINAL_STAGE in LOCAL_APPROVAL, BACK_TO_REVIEW, UPLOAD_LOCAL_APPROVAL
- README: FRONTEND_VARIABLES_LOCAL_APPROVAL_REQUIRED (local approval mandatory, UI only)
- FRONTEND_VARIABLES_LOCAL_APPROVAL_REQUIRED="false" in production (frontend-environment.sh) and development: the local approval is not mandatory for now

### Fixed
- Avoid splitting fields in samples from the template
- PDF alignment
- PDF: texts with HTML (links, formatting) shown as in the frontend

### Removed
- Application Form
- Only a sample option
