# =============================================================================
# activities.hcl
# Quizzes and questions used as knowledge checks throughout the lab.
# Each `quiz` is embedded in a page via the page's `activities` map and an
# <instruqt-quiz id="..."></instruqt-quiz> tag in that page's markdown.
# =============================================================================

# ---------------------------------------------------------------------------
# Chapter 1 — Welcome to L1 Support (3-question knowledge check)
# ---------------------------------------------------------------------------
resource "quiz" "welcome_check" {
  questions = [
    resource.single_choice_question.welcome_goal,
    resource.single_choice_question.welcome_escalate,
    resource.multiple_choice_question.welcome_objectives,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "welcome_goal" {
  question    = "What is the primary goal of L1 Support?"
  answer      = "Provide timely responses and resolve common issues efficiently"
  distractors = [
    "Develop new platform features",
    "Manage the company's finances",
    "Design marketing campaigns",
  ]
  hints = ["Think about response time and resolving common issues."]
}

resource "single_choice_question" "welcome_escalate" {
  question    = "When should an issue be escalated?"
  answer      = "When it needs deeper technical investigation or you are blocked after initial troubleshooting"
  distractors = [
    "Only at the end of the working day",
    "Never — L1 must resolve everything alone",
    "Only if the customer asks for a manager",
  ]
}

resource "multiple_choice_question" "welcome_objectives" {
  question = "Which of the following are objectives of this onboarding lab? (Select all that apply)"
  answer = [
    "Handle and categorize support tickets",
    "Escalate issues appropriately",
    "Navigate the core support tools",
  ]
  distractors = [
    "Write and deploy production backend code",
    "Approve customer refunds",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 2 — Account & Tools Access (assessment)
# ---------------------------------------------------------------------------
resource "quiz" "tools_check" {
  questions = [
    resource.single_choice_question.tools_ticketing,
    resource.single_choice_question.tools_monitoring,
    resource.multiple_choice_question.tools_comms,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "tools_ticketing" {
  question    = "Which tool is used for ticket management?"
  answer      = "Unthread"
  distractors = ["Grafana", "GitHub", "Zoom"]
}

resource "single_choice_question" "tools_monitoring" {
  question    = "Which tool is used for monitoring platform metrics?"
  answer      = "Grafana"
  distractors = ["Unthread", "Linear", "Gmail"]
}

resource "multiple_choice_question" "tools_comms" {
  question = "Which of these are communication platforms used at Instruqt? (Select all that apply)"
  answer = ["Slack", "Zoom"]
  distractors = ["Grafana", "Retool"]
}

# ---------------------------------------------------------------------------
# Chapter 3 — Product Knowledge (assessment)
# ---------------------------------------------------------------------------
resource "quiz" "product_check" {
  questions = [
    resource.single_choice_question.product_track,
    resource.single_choice_question.product_challenge,
    resource.single_choice_question.product_sandbox,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "product_track" {
  question    = "What is a Track?"
  answer      = "A collection of learning modules or challenges that guide users through a structured experience"
  distractors = [
    "A single line of configuration code",
    "A type of customer support ticket",
    "A monitoring dashboard",
  ]
}

resource "single_choice_question" "product_challenge" {
  question    = "What is a Challenge?"
  answer      = "An individual learning unit within a track"
  distractors = [
    "A billing dispute raised by a customer",
    "A type of Slack channel",
    "A production incident severity level",
  ]
}

resource "single_choice_question" "product_sandbox" {
  question    = "What is a Sandbox?"
  answer      = "A temporary environment where users interact with technologies and complete hands-on tasks"
  distractors = [
    "A permanent customer database",
    "A customer communication template",
    "A billing report",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 4 — Support Processes & Procedures (scenario assessment)
# ---------------------------------------------------------------------------
resource "quiz" "support_check" {
  questions = [
    resource.single_choice_question.support_severity,
    resource.single_choice_question.support_when_escalate,
    resource.multiple_choice_question.support_escalation_contents,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "support_severity" {
  question    = "A customer reports that all workshop participants are unable to start sandboxes. What severity would you assign?"
  answer      = "P1 (Critical)"
  distractors = ["P2 (High)", "P3 (Medium)", "P4 (Low)"]
  hints = ["Consider the breadth of customer impact: it affects all participants."]
}

resource "single_choice_question" "support_when_escalate" {
  question    = "When should a P1 incident be escalated?"
  answer      = "Immediately — never delay escalation for a confirmed high-severity production incident"
  distractors = [
    "After waiting 24 hours",
    "Only during standard business hours",
    "Only after the customer escalates first",
  ]
}

resource "multiple_choice_question" "support_escalation_contents" {
  question = "What information should be included in an escalation? (Select all that apply)"
  answer = [
    "Ticket reference",
    "Customer impact summary",
    "Steps already performed",
    "Timeline of the issue",
  ]
  distractors = [
    "Personal opinions about the customer",
    "The customer's payment card number",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 5 — Ticket Handling (hands-on triage assessment)
# ---------------------------------------------------------------------------
resource "quiz" "ticket_check" {
  questions = [
    resource.single_choice_question.ticket_priority,
    resource.single_choice_question.ticket_escalate,
    resource.multiple_choice_question.ticket_documentation,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "ticket_priority" {
  question    = "A customer reports a production outage affecting multiple users. What priority is this?"
  answer      = "Critical"
  distractors = ["Low", "Medium", "Informational"]
}

resource "single_choice_question" "ticket_escalate" {
  question    = "A ticket describes a widespread platform issue you cannot resolve after initial troubleshooting. Should it be escalated?"
  answer      = "Yes — widespread impact and being blocked after initial troubleshooting are escalation triggers"
  distractors = [
    "No — L1 must always resolve tickets without escalation",
    "Only if the customer is a paying enterprise account",
    "Only after 48 hours have passed",
  ]
}

resource "multiple_choice_question" "ticket_documentation" {
  question = "What information should a well-documented ticket include? (Select all that apply)"
  answer = [
    "Issue summary",
    "Troubleshooting steps performed",
    "Customer impact",
    "Relevant screenshots or logs",
  ]
  distractors = [
    "The engineer's lunch schedule",
    "Unrelated personal notes",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 6 — Performance Expectations (knowledge check)
# ---------------------------------------------------------------------------
resource "quiz" "performance_check" {
  questions = [
    resource.single_choice_question.perf_sla,
    resource.single_choice_question.perf_csat,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "perf_sla" {
  question    = "What is the ticket acknowledgement target?"
  answer      = "Within 15 minutes"
  distractors = ["Within 5 minutes", "Within 1 hour", "Within 24 hours"]
}

resource "single_choice_question" "perf_csat" {
  question    = "What is the target customer satisfaction score?"
  answer      = "At least 4 out of 5"
  distractors = ["At least 2 out of 5", "Exactly 3 out of 5", "There is no target"]
}

# ---------------------------------------------------------------------------
# Chapter 7 — Advanced Training / Monitoring & Troubleshooting (assessment)
# ---------------------------------------------------------------------------
resource "quiz" "monitoring_check" {
  questions = [
    resource.single_choice_question.mon_grafana,
    resource.single_choice_question.mon_gcp,
    resource.multiple_choice_question.mon_logs,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "mon_grafana" {
  question    = "What is Grafana used for?"
  answer      = "Monitoring platform usage, observing system metrics, and troubleshooting incidents"
  distractors = [
    "Managing customer support tickets",
    "Writing customer-facing documentation",
    "Sending invoices to customers",
  ]
}

resource "single_choice_question" "mon_gcp" {
  question    = "What is GCP Log Explorer used for?"
  answer      = "Investigating logs generated by services running on Google Cloud Platform"
  distractors = [
    "Editing track content",
    "Live chat with customers",
    "Tracking team holidays",
  ]
}

resource "multiple_choice_question" "mon_logs" {
  question = "What information should you collect from logs before escalating? (Select all that apply)"
  answer = [
    "Relevant log entries",
    "Timestamps",
    "Error messages",
  ]
  distractors = [
    "The customer's social media handles",
    "Unrelated marketing metrics",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 9 — Customer Communication (assessment)
# ---------------------------------------------------------------------------
resource "quiz" "communication_check" {
  questions = [
    resource.single_choice_question.comm_ack,
    resource.single_choice_question.comm_expectations,
  ]
  show_hints   = true
  show_answers = true
  attempts     = -1
}

resource "single_choice_question" "comm_ack" {
  question    = "What should be included in an acknowledgement message?"
  answer      = "Clear recognition of the issue and assurance that it is being reviewed"
  distractors = [
    "A detailed root-cause analysis before any investigation",
    "A promise of a specific refund amount",
    "An immediate escalation to the CEO",
  ]
}

resource "single_choice_question" "comm_expectations" {
  question    = "Why is setting expectations important in customer communication?"
  answer      = "It reassures customers and reduces uncertainty about how and when their issue will be handled"
  distractors = [
    "It allows support to avoid responding altogether",
    "It guarantees the issue is the customer's fault",
    "It removes the need to document the ticket",
  ]
}

# ---------------------------------------------------------------------------
# Chapter 10 — Final Assessment (comprehensive, 10 questions)
# ---------------------------------------------------------------------------
resource "quiz" "final_assessment" {
  questions = [
    resource.single_choice_question.final_unthread,
    resource.single_choice_question.final_grafana,
    resource.single_choice_question.final_escalate_when,
    resource.multiple_choice_question.final_escalation_info,
    resource.single_choice_question.final_ack_sla,
    resource.single_choice_question.final_gcp,
    resource.single_choice_question.final_categorization,
    resource.multiple_choice_question.final_before_escalating,
    resource.single_choice_question.final_sandbox,
    resource.single_choice_question.final_csat,
  ]
  show_hints   = false
  show_answers = true
  attempts     = 2
}

resource "single_choice_question" "final_unthread" {
  question    = "What is the purpose of Unthread?"
  answer      = "Managing support tickets and customer communication"
  distractors = ["Monitoring system metrics", "Storing source code", "Building track content"]
}

resource "single_choice_question" "final_grafana" {
  question    = "What is Grafana used for?"
  answer      = "Monitoring platform usage and observing system metrics"
  distractors = ["Managing tickets", "Customer billing", "Writing documentation"]
}

resource "single_choice_question" "final_escalate_when" {
  question    = "When should an issue be escalated?"
  answer      = "When it needs deeper technical investigation, has widespread impact, or you are blocked after initial troubleshooting"
  distractors = [
    "Only at the end of the day",
    "Never, regardless of severity",
    "Only when convenient",
  ]
}

resource "multiple_choice_question" "final_escalation_info" {
  question = "What information should be included in an escalation? (Select all that apply)"
  answer = [
    "Ticket reference",
    "Customer impact summary",
    "Steps already performed",
    "Relevant screenshots or logs",
  ]
  distractors = [
    "The customer's password",
    "Personal opinions about the customer",
  ]
}

resource "single_choice_question" "final_ack_sla" {
  question    = "What is the ticket acknowledgement target?"
  answer      = "Within 15 minutes"
  distractors = ["Within 1 hour", "Within 24 hours", "There is no target"]
}

resource "single_choice_question" "final_gcp" {
  question    = "What is GCP Log Explorer used for?"
  answer      = "Investigating logs from services running on Google Cloud Platform"
  distractors = ["Editing tracks", "Customer chat", "Scheduling meetings"]
}

resource "single_choice_question" "final_categorization" {
  question    = "What is the purpose of ticket categorization?"
  answer      = "To route and prioritize issues correctly and improve escalation efficiency"
  distractors = [
    "To decide which customers to ignore",
    "To replace troubleshooting entirely",
    "To set the company's pricing",
  ]
}

resource "multiple_choice_question" "final_before_escalating" {
  question = "What should be reviewed or gathered before escalating an issue? (Select all that apply)"
  answer = [
    "Relevant logs and error messages",
    "Steps already performed",
    "Customer impact",
  ]
  distractors = [
    "The customer's personal social media activity",
    "Unrelated marketing reports",
  ]
}

resource "single_choice_question" "final_sandbox" {
  question    = "What is a Sandbox?"
  answer      = "A temporary environment for hands-on interaction with technologies"
  distractors = [
    "A permanent production database",
    "A customer billing record",
    "A type of Slack channel",
  ]
}

resource "single_choice_question" "final_csat" {
  question    = "What is the target customer satisfaction score?"
  answer      = "At least 4 out of 5"
  distractors = ["At least 1 out of 5", "Exactly 2 out of 5", "There is no target"]
}
