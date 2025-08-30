resource "pagerduty_user" "this" {
  for_each = local.users
  name     = each.value.name
  email    = each.value.email
  color    = each.value.color
  role     = each.value.role
}

locals {
  users = {
    milos = {
      email = "milos.stojanovic@devops.io"
      role  = "admin"
      color = "dark-olive-green"
      name  = "Milos Stojanovic"
    }
  }
}

resource "pagerduty_service" "this" {
  name                    = "infrastructure-service"
  escalation_policy       = pagerduty_escalation_policy.this.id
  acknowledgement_timeout = 600
  auto_resolve_timeout    = 14400
}

resource "pagerduty_escalation_policy" "this" {
  name      = "infrastructure-policy"
  num_loops = 3

  rule {
    escalation_delay_in_minutes = 10

    target {
      type = "schedule_reference"
      id   = pagerduty_schedule.this.id
    }
  }
}

resource "pagerduty_schedule" "this" {
  name      = "weekly-on-call"
  time_zone = "Europe/Belgrade"

  layer {
    name                         = "weekly_layer"
    start                        = "2024-09-02T00:00:00Z"
    rotation_virtual_start       = "2024-09-02T00:00:00Z"
    rotation_turn_length_seconds = 604800

    users = [pagerduty_user.this["milos"].id]
  }
}

resource "pagerduty_service_integration" "this" {
  name       = "general-integration"
  service    = pagerduty_service.this.id
  type       = "events_api_v2_inbound_integration"
}
