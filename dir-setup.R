# ============================================================
# MAF900 Directory Setup Script
# ============================================================
# This script creates the standard folder structure for a
# reproducible research project.
#
# Git does not track empty folders. Therefore, this script also
# creates a small visible placeholder file called gitkeep.txt
# inside each folder.
# ============================================================

library(tidyverse)
library(here)

# Define standard project folders ----

project_dirs <- c(
  here("data", "raw"),
  here("data", "processed"),
  here("code"),
  here("output", "tables"),
  here("output", "figures"),
  here("reports")
)

# Create folders if they do not already exist ----

walk(
  project_dirs,
  ~ dir.create(.x, recursive = TRUE, showWarnings = FALSE)
)

# Create visible placeholder files for GitHub ----

placeholder_files <- file.path(project_dirs, "gitkeep.txt")

walk(
  placeholder_files,
  ~ if (!file.exists(.x)) {
    writeLines(
      "This placeholder file allows Git to keep this folder in the repository.",
      .x
    )
  }
)

message("MAF900 project folder structure is ready.")