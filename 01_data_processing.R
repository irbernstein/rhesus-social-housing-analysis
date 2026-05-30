# =============================================================================
# BIO 579 Final Project — Script 1: Data Processing
# =============================================================================
# Course:   BIO 579 – Data Analysis and Visualization in R
#           Arizona State University, Summer 2024
#
# Purpose:  Loads and joins demographic and group housing history data for
#           rhesus macaques at the Oregon National Primate Research Center
#           (ONPRC). Creates analysis-ready subsets used in Script 2.
#
# Inputs:   - data/demographics.csv
#           - data/group_hx.csv
#
# Outputs:  The following objects are used directly in Script 2:
#             all_animals          — full colony snapshot (N = 4,385)
#             all_caged_animals    — non-group-housed animals only
#             spf_caged_animals    — SPF-4 caged animals (excludes viral exemptions)
#             spf_mature_animals   — SPF-4 caged adults and seniors, paired or single
#
# Notes:    Raw data are not included in this repository as they are drawn
#           from a proprietary institutional database (PRIMe/LabKey at ONPRC).
#           Animal IDs in the data files have been anonymized.
# =============================================================================

library(tidyverse)


# -----------------------------------------------------------------------------
# 1. Load data
# -----------------------------------------------------------------------------

demographics <- read_csv("data/demographics.csv")
group_hx     <- read_csv("data/group_hx.csv")


# -----------------------------------------------------------------------------
# 2. Aggregate group housing history per animal
# -----------------------------------------------------------------------------
# Sums total days in social group housing across all records for each animal,
# then converts to years for readability.

group_time_total <- group_hx |>
  group_by(animal_id) |>
  summarize(days_in_group_total = sum(days_in_group))


# -----------------------------------------------------------------------------
# 3. Join and clean full dataset
# -----------------------------------------------------------------------------

all_animals <- demographics |>
  left_join(group_time_total, by = "animal_id") |>
  mutate(
    years_in_group_total      = round(days_in_group_total / 365, 2),
    cagemate_age_diff         = age_years - cm1_age,
    cagemate_age_diff_absolute = abs(cagemate_age_diff),
    # Set factor level order for age class and pairing category
    age_class_name  = factor(age_class_name,
                             levels = c("infant", "juvenile", "subadult", "adult", "senior")),
    pair_category   = factor(pair_category,
                             levels = c("Cage, Single", "Cage, Grooming", "Cage, Paired", "Group"))
  ) |>
  select(-c(cagemate2:cm3_age_class)) |>
  relocate(c(days_in_group_total, years_in_group_total), .after = dam_id)


# -----------------------------------------------------------------------------
# 4. Create analysis subsets
# -----------------------------------------------------------------------------

# All non-group-housed (caged) animals
all_caged_animals <- all_animals |>
  filter(pair_category %in% c("Cage, Single", "Cage, Paired", "Cage, Grooming"))

# SPF-4 caged animals only
# Non-SPF animals may be singly housed for viral status reasons (IACUC-approved
# exemptions) rather than behavioral incompatibility, so they are excluded from
# analyses of pairing outcome.
spf_caged_animals <- all_caged_animals |>
  filter(viral_status == "SPF 4")

# SPF-4 mature (adult and senior) caged animals, paired or single only
# Used for ANOVA and group history comparisons in Script 2.
spf_mature_animals <- spf_caged_animals |>
  filter(
    age_class_name %in% c("adult", "senior"),
    pair_category  %in% c("Cage, Paired", "Cage, Single")
  )
