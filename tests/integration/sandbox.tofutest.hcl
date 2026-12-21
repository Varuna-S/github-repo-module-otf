provider "github" {
  owner = "Varuna-S"
}

variables {
  repository_name = "module-test-sandbox"
}

# Repository Ruleset 
run "github_repository_ruleset_base" {
  command = apply

  # Verify variable wiring
  assert {
    condition     = github_repository_ruleset.base.repository == var.repository_name
    error_message = "github_repository_ruleset.base.repository should be equal to var.repository_name"
  }

  # Verify all the hardcodes
  assert {
    condition     = github_repository_ruleset.base.target == "branch"
    error_message = "github_repository_ruleset.base.target should be equal to branch"
  }

  assert {
    condition     = github_repository_ruleset.base.enforcement == "active"
    error_message = "github_repository_ruleset.base.enforcement should be equal to active"
  }

  assert {
    condition     = github_repository_ruleset.base.conditions[0].ref_name[0].include == tolist(["~DEFAULT_BRANCH"])
    error_message = "github_repository_ruleset.base.conditions.ref_name.include should be exactly [\"~DEFAULT_BRANCH\"]"
  }

  assert {
    condition     = length(github_repository_ruleset.base.conditions[0].ref_name[0].exclude) == 0
    error_message = "github_repository_ruleset.base.conditions.ref_name.exclude should be empty"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].deletion == true
    error_message = "github_repository_ruleset.base.rules.deletion should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].required_linear_history == true
    error_message = "github_repository_ruleset.base.rules.required_linear_history should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].required_signatures == true
    error_message = "github_repository_ruleset.base.rules.required_signatures should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].non_fast_forward == true
    error_message = "github_repository_ruleset.base.rules.non_fast_forward should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].pull_request[0].dismiss_stale_reviews_on_push == true
    error_message = "github_repository_ruleset.base.rules.pull_request.dismiss_stale_reviews_on_push should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].pull_request[0].required_review_thread_resolution == true
    error_message = "github_repository_ruleset.base.rules.pull_request.required_review_thread_resolution should be equal to true"
  }

  assert {
    condition     = github_repository_ruleset.base.rules[0].pull_request[0].allowed_merge_methods == tolist(["squash"])
    error_message = "github_repository_ruleset.base.rules.pull_request.allowed_merge_methods should be exactly [\"squash\"]"
  }
}

# Workflow Repository Permissions
run "github_workflow_repository_permissions_base" {
  command = apply

  # Verify variable wiring
  assert {
    condition = github_workflow_repository_permissions.base.repository == var.repository_name
    error_message = "github_workflow_repository_permissions.base.repository should be equal to var.repository_name"
  }

  # Verify all the hardcodes
  assert {
    condition = github_workflow_repository_permissions.base.default_workflow_permissions == "read"
    error_message = "github_workflow_repository_permissions.base.default_workflow_permissions should be equal to \"read\""
  }

  assert {
    condition = github_workflow_repository_permissions.base.can_approve_pull_request_reviews == false
    error_message = "github_workflow_repository_permissions.base.can_approve_pull_request_reviews should be equal to false"
  }
}

# Repository Vulnerability Alerts
run "github_repository_vulnerability_alerts_base" {
  command = apply

  # Verify variable wiring
  assert {
    condition = github_repository_vulnerability_alerts.base.repository == var.repository_name
    error_message = "github_repository_vulnerability_alerts.base.repository should be equal to var.repository_name"
  }

  # Verify all the hardcodes
  assert {
    condition = github_repository_vulnerability_alerts.base.enabled == true
    error_message = "github_repository_vulnerability_alerts.base.enabled should be equal to true"
  }
}
