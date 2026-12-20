resource "google_artifact_registry_repository" "recipe_box" {
  project       = var.project_id
  location      = var.region
  repository_id = "recipe-box-repo"
  description   = "Recipe Box container repository"
  format        = "DOCKER"

  cleanup_policy_dry_run = false

  cleanup_policies {
    id     = "delete-old-images"
    action = "DELETE"
    condition {
      tag_state = "ANY"
    }
  }

  cleanup_policies {
    id     = "keep-minimum-versions"
    action = "KEEP"
    most_recent_versions {
      keep_count = 3
    }
  }
}
