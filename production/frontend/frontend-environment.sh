#!/bin/sh

# Sourced by /app/entrypoint.sh, which defines setdefault.
setdefault FRONTEND_PROJECT_CONFIG_PATH "/app/frontend/frontend-project-configs.json"
# export FRONTEND_BASEURL="http://project-manager-ui:8099" #################################### <= Please configure me
setdefault FRONTEND_SITES_PROJECTMINUSDASHBOARD "/"
setdefault FRONTEND_SITES_PROJECTMINUSVIEW "/project-view"
setdefault ASSETS_DIRECTORY "/app/frontend/assets"

setdefault FRONTEND_VARIABLES_FAVICON_URL "${BACKEND_BASEURL}/assets/favicon.png"
setdefault FRONTEND_VARIABLES_LOGO_URL "${BACKEND_BASEURL}/assets/logo-dktk-sign.svg"
setdefault FRONTEND_VARIABLES_PROJECT_URL "https://dktk.dkfz.de/"
setdefault FRONTEND_VARIABLES_LOGO_TEXT "dktk"
setdefault FRONTEND_VARIABLES_LOGO_HTML "${BACKEND_BASEURL}/assets/logo.html"
setdefault FRONTEND_VARIABLES_LOGO_CSS "${BACKEND_BASEURL}/assets/logo.css"
setdefault FRONTEND_VARIABLES_FRONTEND_NAME "<b>DKTK BioDataHub</b> Data Request"
setdefault FRONTEND_VARIABLES_PAGE_TITLE "Data Request"
setdefault FRONTEND_VARIABLES_FEASIBILITY_PAGE_SIZE "5"
# Width of the feasibility table: compact (at least 32rem, default), medium (at least 48rem) or full (whole card).
setdefault FRONTEND_VARIABLES_FEASIBILITY_TABLE_WIDTH "compact"
# Alignment of the feasibility table's value columns: standard (numbers right, text left, default), left or right.
setdefault FRONTEND_VARIABLES_FEASIBILITY_TABLE_ALIGNMENT "standard"
# Local approval of each site mandatory (true: the request cannot skip it, the site sends the query only with it;
# UI only) or not (false: a missing one is "not provided"). Not mandatory for now.
setdefault FRONTEND_VARIABLES_LOCAL_APPROVAL_REQUIRED "false"
# Names of the phases shown to the users (UI; internally REVIEW, CENTRAL_APPROVAL, LOCAL_APPROVAL),
# the same in every deployment. PROJECT_STATE_LABEL_<STATE> works for any state.
setdefault FRONTEND_VARIABLES_PROJECT_STATE_LABEL_REVIEW "First approval"
setdefault FRONTEND_VARIABLES_PROJECT_STATE_LABEL_CENTRAL_APPROVAL "Central approval"
setdefault FRONTEND_VARIABLES_PROJECT_STATE_LABEL_LOCAL_APPROVAL "Site approval"
# Texts of the Status tab: the request's card and its phase, the card with the sites, and the button that
# ends the central approval.
setdefault FRONTEND_VARIABLES_GLANCE_PANEL_TITLE "At a Glance"
setdefault FRONTEND_VARIABLES_PHASE_LABEL "Phase"
setdefault FRONTEND_VARIABLES_SITES_PANEL_TITLE "Status"
setdefault FRONTEND_VARIABLES_START_LOCAL_APPROVAL_BUTTON_TEXT "Start site approval"
setdefault FRONTEND_VARIABLES_PHASE_STEPPER_PROJECT_ROLES "PROJECT_MANAGER_ADMIN"
# Texts of the Documents tab: the card with the PDF of the request and the card for any further document
setdefault FRONTEND_VARIABLES_REQUEST_PDF_PANEL_TITLE "Request PDF"
setdefault FRONTEND_VARIABLES_OTHER_DOCUMENTS_PANEL_TITLE "Documents"
setdefault FRONTEND_VARIABLES_CREATE_REQUEST_ORGANISATION_ROLES "PROJECT_MANAGER_ADMIN"
setdefault FRONTEND_VARIABLES_CREATE_REQUEST_DEFAULT_QUERY_FORMAT "AST_DATA"
# Lines shown for a normal form-field description before the UI offers "Show more".
setdefault FRONTEND_VARIABLES_FORM_FIELD_DESCRIPTION_COLLAPSED_LINES "2"
# Spacing between the fields of the summary and the request view: compact or airy (the draft's field gap here).
setdefault FRONTEND_VARIABLES_SUMMARY_SPACING "airy"
# Colour of the notice listing the missing mandatory fields in the draft's Summary step: yellow (default), blue or red.
setdefault FRONTEND_VARIABLES_MISSING_FIELDS_NOTICE_COLOR "blue"
setdefault FRONTEND_VARIABLES_DEFAULT_ERROR_MESSAGE_FOR_USER_ACTIONS "The action could not be completed. Please try again. If the problem persists, please contact technical support at biodatahub@dkfz-heidelberg.de."
setdefault FRONTEND_VARIABLES_PROJECT_DASHBOARD_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_PROJECT_DETAIL_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_DOCUMENT_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_NOTIFICATION_TIMESTAMP_DISPLAY_FORMAT "DATE_TIME_WITH_SECONDS_FORMAT"
