# =============================================================================
# layouts.hcl
# =============================================================================

# Default: instructions only (used by most pages).
resource "layout" "single_panel" {
  column {
    width = "100"
    instructions {
      title = "Instructions"
    }
  }
}

# Tools layout for Account & Tools Access + Product Knowledge "Try It Yourself".
# Instructions on the left, the core support tools as tabs on the right.
resource "layout" "tools_access" {
  column {
    width = "60"
    instructions {
      title = "Instructions"
    }
  }
  column {
    width = "40"
    tab "linear" {
      target = resource.external_website.linear
    }
    tab "unthread" {
      target = resource.external_website.unthread
    }
    tab "grafana" {
      target = resource.external_website.grafana
    }
    tab "instruqt" {
      target = resource.external_website.instruqt_play
    }
  }
}

# Product Knowledge layout: instructions + only the Instruqt tab
# (the Product Knowledge activity is about exploring/creating a track).
resource "layout" "product_track" {
  column {
    width = "60"
    instructions {
      title = "Instructions"
    }
  }
  column {
    width = "40"
    tab "instruqt" {
      target = resource.external_website.instruqt_play
    }
  }
}

# Monitoring layout for the Monitoring & Troubleshooting "Try It Yourself".
resource "layout" "monitoring" {
  column {
    width = "60"
    instructions {
      title = "Instructions"
    }
  }
  column {
    width = "40"
    tab "grafana" {
      target = resource.external_website.grafana
    }
    tab "status" {
      target = resource.external_website.status_page
    }
    tab "gcp-logs" {
      target = resource.external_website.gcp_logs
    }
  }
}
