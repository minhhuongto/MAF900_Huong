# ============================================================
# MAF900 Project Setup Script
# ============================================================
# This script shows how the R package environment for this
# project was created.
#
# Students:
# If you downloaded this project from GitHub, you usually do
# NOT need to run the whole script.
#
# Instead, open the .Rproj file and run:
#
#     renv::restore()
#
# This will install or link the package versions recorded in
# renv.lock.
# ============================================================


# 1. Install renv if it is not already installed ----

if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}


# 2. Initialise renv for this project ----
# Only run this when creating a new project from scratch.
# Do not run this again if the project already has renv.lock.

# renv::init()


# 3. Make sure renv uses the package cache ----
# This helps avoid reinstalling the same packages again and again.

renv::settings$use.cache(TRUE)


# 4. Install the standard MAF900 packages ----
# This is usually done once by the instructor when creating
# the template project.

renv::install(c(
  "tidyverse",
  "readxl",
  "wbstats",
  "DBI",
  "RPostgres",
  "dbplyr",
  "here",
  "knitr",
  "rmarkdown"
))


# 5. Record package versions in renv.lock ----
# The lockfile is what allows another person to reproduce
# the same package environment later.

renv::snapshot()
