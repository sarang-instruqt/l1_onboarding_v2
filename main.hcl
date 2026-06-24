resource "lab" "main" {
  title       = "L1 Support Onboarding - Instruqt"
  description = "Learn the workflows, tools, responsibilities, and support processes required for L1 Support at Instruqt.\n\nThis onboarding lab introduces the core support workflow, ticket handling procedures, escalation paths, monitoring tools, customer communication expectations, and team collaboration practices needed for successful L1 Support operations. Hands-on activities and knowledge checks reinforce each section, with a final assessment to validate understanding."

  layout = resource.layout.single_panel

  settings {
    theme = "modern-dark"

    timelimit {
      duration   = "100m"
      show_timer = true
      extend     = "30m"
    }

    idle {
      enabled      = true
      timeout      = "30m"
      show_warning = true
    }

    controls {
      show_stop = true
    }
  }
  content {
    chapter "__default" {
      title = "Default"
      page "welcome-to-l1-support" {
        title     = "Welcome to L1 Support"
        reference = resource.page.welcome-to-l1-support
      }
      page "account--tools-access" {
        title     = "Account & Tools Access"
        layout    = resource.layout.tools_access
        reference = resource.page.account--tools-access
      }
      page "product-knowledge" {
        title     = "Product Knowledge"
        layout    = resource.layout.tools_access
        reference = resource.page.product-knowledge
      }
      page "support-processes--procedures" {
        title     = "Support Processes & Procedures"
        reference = resource.page.support-processes--procedures
      }
      page "ticket-handling" {
        title     = "Ticket Handling"
        reference = resource.page.ticket-handling
      }
      page "performance-expectations" {
        title     = "Performance Expectations"
        reference = resource.page.performance-expectations
      }
      page "advanced-training" {
        title     = "Advanced Training"
        layout    = resource.layout.monitoring
        reference = resource.page.advanced-training
      }
      page "team-integration--help" {
        title     = "Team Integration & Help"
        reference = resource.page.team-integration--help
      }
      page "customer-communication" {
        title     = "Customer Communication"
        reference = resource.page.customer-communication
      }
      page "final-assessment" {
        title     = "Final Assessment"
        reference = resource.page.final-assessment
      }
    }
  }
}
