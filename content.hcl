# =============================================================================
# content.hcl
# Page resources. Pages with knowledge checks expose them through the
# `activities` map; the matching <instruqt-quiz id="..."> tag lives in the
# page's markdown file.
# =============================================================================

resource "page" "welcome-to-l1-support" {
  title = "Welcome to L1 Support"
  file  = "instructions/__default/welcome-to-l1-support.md"

  activities = {
    "welcome_check" = resource.quiz.welcome_check
  }
}

resource "page" "account--tools-access" {
  title = "Account & Tools Access"
  file  = "instructions/__default/account--tools-access.md"

  activities = {
    "tools_check" = resource.quiz.tools_check
  }
}

resource "page" "product-knowledge" {
  title = "Product Knowledge"
  file  = "instructions/__default/product-knowledge.md"

  activities = {
    "product_check" = resource.quiz.product_check
  }
}

resource "page" "support-processes--procedures" {
  title = "Support Processes & Procedures"
  file  = "instructions/__default/support-processes--procedures.md"

  activities = {
    "support_check" = resource.quiz.support_check
  }
}

resource "page" "ticket-handling" {
  title = "Ticket Handling"
  file  = "instructions/__default/ticket-handling.md"

  activities = {
    "ticket_check" = resource.quiz.ticket_check
  }
}

resource "page" "performance-expectations" {
  title = "Performance Expectations"
  file  = "instructions/__default/performance-expectations.md"

  activities = {
    "performance_check" = resource.quiz.performance_check
  }
}

resource "page" "advanced-training" {
  title = "Advanced Training"
  file  = "instructions/__default/advanced-training.md"

  activities = {
    "monitoring_check" = resource.quiz.monitoring_check
  }
}

resource "page" "team-integration--help" {
  title = "Team Integration & Help"
  file  = "instructions/__default/team-integration--help.md"
}

resource "page" "customer-communication" {
  title = "Customer Communication"
  file  = "instructions/__default/customer-communication.md"

  activities = {
    "communication_check" = resource.quiz.communication_check
  }
}

resource "page" "final-assessment" {
  title = "Final Assessment"
  file  = "instructions/__default/final-assessment.md"

  activities = {
    "final_assessment" = resource.quiz.final_assessment
  }
}
