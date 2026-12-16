#!/bin/sh

# Sourced by /app/entrypoint.sh, which defines setdefault: these are defaults an
# operator can override from the container environment.

setdefault FRONTEND_PROJECT_CONFIG_PATH "/app/frontend/frontend-project-configs.json"
# export FRONTEND_BASEURL="http://project-manager-ui:8099" #################################### <= Please configure me
setdefault FRONTEND_SITES_PROJECTMINUSDASHBOARD "/"
setdefault FRONTEND_SITES_PROJECTMINUSVIEW "/project-view"
setdefault ASSETS_DIRECTORY "/app/frontend/assets"

setdefault FRONTEND_VARIABLES_FAVICON_URL "${BACKEND_BASEURL}/assets/favicon.png"
setdefault FRONTEND_VARIABLES_LOGO_URL "${BACKEND_BASEURL}/assets/cce-logo.svg"
setdefault FRONTEND_VARIABLES_PROJECT_URL "https://www.cancercoreeurope.eu/"
setdefault FRONTEND_VARIABLES_LOGO_TEXT "cce"
setdefault FRONTEND_VARIABLES_LOGO_CSS "${BACKEND_BASEURL}/assets/logo.css"
setdefault FRONTEND_VARIABLES_FRONTEND_NAME "<b>CCE VDC</b> Data Request"
setdefault FRONTEND_VARIABLES_PAGE_TITLE "Data Request"
# Name of the central approval committee shown to the users; internally CENTRAL_APPROVAL_COMMITTEE.
setdefault FRONTEND_VARIABLES_CENTRAL_APPROVAL_COMMITTEE_NAME "CCE Central Initial Review Committee"
# Sites per page of the feasibility table: the number of sites of production/generate_bridgeheads.sh on the server
# (production 6, test 8), so that all sites fit on one page (no pagination). Not derived automatically: update it
# when sites are added.
setdefault FRONTEND_VARIABLES_FEASIBILITY_PAGE_SIZE "6" "8"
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
setdefault FRONTEND_VARIABLES_GLANCE_PANEL_TITLE "General status"
setdefault FRONTEND_VARIABLES_PHASE_LABEL "Current phase"
setdefault FRONTEND_VARIABLES_SITES_PANEL_TITLE "Site progress"
setdefault FRONTEND_VARIABLES_START_LOCAL_APPROVAL_BUTTON_TEXT "Central approval granted"
# Documents tab: the card with the PDF of the request, and the card for any further document (not the ethics vote,
# script, publication or report)
setdefault FRONTEND_VARIABLES_REQUEST_PDF_PANEL_TITLE "Request PDF"
setdefault FRONTEND_VARIABLES_OTHER_DOCUMENTS_PANEL_TITLE "Additional documents"
setdefault FRONTEND_VARIABLES_PHASE_STEPPER_PROJECT_ROLES "PROJECT_MANAGER_ADMIN,CREATOR"
setdefault FRONTEND_VARIABLES_CREATE_REQUEST_ORGANISATION_ROLES "PROJECT_MANAGER_ADMIN"
setdefault FRONTEND_VARIABLES_CREATE_REQUEST_DEFAULT_QUERY_FORMAT "AST_DATA"
# Lines shown for a normal form-field description before the UI offers "Show more".
setdefault FRONTEND_VARIABLES_FORM_FIELD_DESCRIPTION_COLLAPSED_LINES "2"
# Spacing between the fields of the summary and the request view: compact or airy (half the draft's field gap here).
setdefault FRONTEND_VARIABLES_SUMMARY_SPACING "compact"
# Colour of the notice listing the missing mandatory fields in the draft's Summary step: yellow (default), blue or red.
setdefault FRONTEND_VARIABLES_MISSING_FIELDS_NOTICE_COLOR "yellow"
setdefault FRONTEND_VARIABLES_DEFAULT_ERROR_MESSAGE_FOR_USER_ACTIONS "The action could not be completed. Please try again. If the problem persists, please contact technical support at biodatahub@dkfz-heidelberg.de."
setdefault FRONTEND_VARIABLES_PROJECT_DASHBOARD_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_PROJECT_DETAIL_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_DOCUMENT_CREATED_AT_DISPLAY_FORMAT "DATE_TIME_FORMAT"
setdefault FRONTEND_VARIABLES_NOTIFICATION_TIMESTAMP_DISPLAY_FORMAT "DATE_TIME_WITH_SECONDS_FORMAT"
