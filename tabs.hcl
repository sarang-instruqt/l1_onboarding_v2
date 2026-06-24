# =============================================================================
# tabs.hcl
# External website tabs used for the "Try It Yourself" hands-on activities.
#
# These tools (Grafana, Google Cloud, Linear, etc.) typically block being
# embedded in an iframe, so each opens in a new browser window/tab instead of
# rendering inline. URLs are taken from the existing onboarding content.
# =============================================================================

resource "external_website" "linear" {
  url                = "https://linear.app/instruqt/agent"
  open_in_new_window = true
}

resource "external_website" "unthread" {
  url                = "https://instruqt.unthread.io/dashboard/home"
  open_in_new_window = true
}

resource "external_website" "grafana" {
  url                = "https://grafana.platform.instruqt.net/"
  open_in_new_window = true
}

resource "external_website" "status_page" {
  url                = "https://status.instruqt.com/"
  open_in_new_window = true
}

resource "external_website" "gcp_logs" {
  url                = "https://console.cloud.google.com/logs/query"
  open_in_new_window = true
}

resource "external_website" "instruqt_play" {
  url                = "https://play.instruqt.com/manage/instruqt"
  open_in_new_window = true
}
