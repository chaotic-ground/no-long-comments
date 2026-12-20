module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=84ef670fc88410fb911bb808c9ac3a88c8ed0ade"

  name        = "no-long-comments"
  description = "Fails a change that adds three or more comment lines in a row"
  topics      = ["github-actions", "lint", "opengrep"]
  required_checks = [
    "catches-a-new-block",
    "ignores-allowed-lines",
    "self",
    "semantic-pull-request",
  ]
  github_actions = var.github_actions
}

import {
  id = "no-long-comments"
  to = module.repo.github_repository.this
}
import {
  id = "no-long-comments:30013945"
  to = module.repo.github_repository_ruleset.default
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "no-long-comments"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
