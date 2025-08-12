resource "aws_codecommit_repository" "default" {
  repository_name = var.codecommit_repo_name
  description     = var.codecommit_description
  default_branch = var.default_branch
  tags = var.tags
}

resource "aws_codepipeline" "default" {
  count    = var.create ? 1 : 0
  name     = var.codepipeline_name
  role_arn = var.codepipeline_role

  artifact_store {
    location = lookup(var.artifact_store, "location", null)
    type     = lookup(var.artifact_store, "type", null)
  }

  depends_on = [
    aws_codecommit_repository.default,
  ]

  stage {
    name = "Source"

    action {
      name             = "Source"
      category         = "Source"
      owner            = "AWS"
      provider         = "CodeCommit"
      version          = "1"
      output_artifacts = ["source_output"]
      namespace        = "SourceVariables"

      configuration = {
        RepositoryName       = var.codecommit_repo_name
        BranchName           = var.branch_name
        OutputArtifactFormat = var.artifact_format
        PollForSourceChanges = true
      }
    }
  }

  dynamic "stage" {
    for_each = var.additional_stages
    content {
      name = stage.value.name

      action {
        name             = stage.value.name
        category         = stage.value.category
        namespace        = try(stage.value.namespace, "")
        configuration    = try(stage.value.configuration, {})
        input_artifacts  = try(stage.value.input_artifacts, [])
        output_artifacts = try(stage.value.output_artifacts, [])
        owner            = try(stage.value.owner, "AWS")
        provider         = try(stage.value.provider, "Manual")
        version          = try(stage.value.version, "1")
      }
    }
  }
}