# =============================================================================
# BIO 579 Final Project — Script 2: Visualizations and Statistical Models
# =============================================================================
# Course:   BIO 579 – Data Analysis and Visualization in R
#           Arizona State University, Summer 2024
#
# Purpose:  Produces all final visualizations and statistical analyses for the
#           project. Requires objects created in Script 1 (01_data_processing.R).
#
# Analyses:
#   - Descriptive plots of colony demographics and housing distributions
#   - Comparison of group housing history between paired and singly housed
#     mature SPF-4 animals, by sex
#   - Two-way ANOVA: effect of pairing status and sex on group history duration
#   - Tukey HSD post-hoc pairwise comparisons
# =============================================================================

library(tidyverse)


# -----------------------------------------------------------------------------
# 1. Colony demographics
# -----------------------------------------------------------------------------

# Count of animals by social housing condition and sex
plot_count_by_housing <- all_animals |>
  ggplot(aes(pair_category, fill = sex)) +
  geom_bar(position = "dodge", color = "black") +
  coord_flip() +
  scale_fill_manual(values = c("plum", "turquoise4")) +
  scale_y_continuous(breaks = seq(0, 2000, 200), limits = c(0, 1500)) +
  scale_x_discrete(labels = c("Single", "Protected Contact", "Paired", "Group")) +
  annotate(geom = "text", x = 1.5, y = 1000, size = 2.5,
           label = "Total rhesus: 4385\n           Males: 1817\n       Females: 2568") +
  theme_minimal() +
  theme(panel.grid.major.y = element_blank()) +
  labs(
    title = "Rhesus Macaques at ONPRC by Social Housing Condition",
    x     = "Social Housing Condition",
    y     = "Count",
    fill  = "Sex"
  )
plot_count_by_housing


# Weight by age and sex — colony overview
plot_wt_by_age_by_sex <- all_animals |>
  ggplot(aes(age_years, weight_kg, color = sex)) +
  geom_point(alpha = 0.4) +
  scale_color_manual(values = c("plum", "turquoise4")) +
  scale_y_continuous(breaks = seq(0, 20, 2)) +
  scale_x_continuous(breaks = seq(0, 30, 2)) +
  theme_minimal() +
  labs(
    title = "Weight by Age and Sex",
    x     = "Age (Years)",
    y     = "Weight (kg)",
    color = "Sex"
  )
plot_wt_by_age_by_sex


# Birth month distribution
birth_months <- data.frame(month = month(mdy(all_animals$birth))) |>
  count(month) |>
  mutate(month_name = month.name[month])

plot_birth_months <- birth_months |>
  ggplot(aes(x = reorder(month_name, -month), n)) +
  geom_col(fill = "slateblue3") +
  coord_flip() +
  theme_minimal() +
  theme(
    panel.grid.major.y = element_blank(),
    axis.title.y       = element_blank()
  ) +
  labs(
    title = "Rhesus Macaques Born Per Month",
    y     = "Count"
  )
plot_birth_months


# Count of caged animals by viral status and pairing condition
plot_count_caged_viral_status <- all_animals |>
  filter(pair_category != "Group") |>
  group_by(pair_category, viral_status) |>
  count() |>
  ggplot(aes(x = reorder(viral_status, n), n, fill = pair_category)) +
  geom_col(position = "dodge", color = "black") +
  scale_fill_manual(values = c("tomato2", "turquoise", "slateblue2"),
                    labels  = c("Single", "Protected Contact", "Paired")) +
  scale_x_discrete(labels = c("SPF-9", "Non-SPF", "SPF-4")) +
  scale_y_continuous(breaks = seq(0, 1500, 150)) +
  theme_minimal() +
  theme(panel.grid.major.x = element_blank()) +
  labs(
    title = "Caged Rhesus by Viral Status and Pairing Condition",
    x     = "Viral Status",
    y     = "Count",
    fill  = "Pairing Condition"
  )
plot_count_caged_viral_status


# -----------------------------------------------------------------------------
# 2. Pairing condition by age class and sex (SPF-4 caged animals)
# -----------------------------------------------------------------------------

plot_pct_ageclass_paircat <- spf_caged_animals |>
  ggplot(aes(age_class_name, fill = pair_category)) +
  geom_bar(position = "fill", alpha = 0.8, color = "black") +
  facet_wrap(~sex, ncol = 1) +
  scale_y_continuous(labels = scales::percent) +
  scale_x_discrete(labels = c("Infant", "Juvenile", "Subadult", "Adult", "Senior")) +
  scale_fill_manual(values = c("tomato2", "turquoise", "slateblue2"),
                    labels  = c("Single", "Protected Contact", "Paired")) +
  theme_minimal() +
  theme(
    legend.position       = "right",
    panel.grid.major.x    = element_blank()
  ) +
  labs(
    title = "Pairing Condition by Age Class in SPF-4 Rhesus",
    x     = "Age Class",
    y     = "Percentage",
    fill  = "Pairing Condition"
  )
plot_pct_ageclass_paircat


# -----------------------------------------------------------------------------
# 3. Group housing history by pairing condition and sex (mature SPF-4 animals)
# -----------------------------------------------------------------------------

# Total years lived in social groups
plot_years_in_groups <- spf_mature_animals |>
  ggplot(aes(pair_category, years_in_group_total, fill = pair_category)) +
  geom_violin(alpha = 0.6) +
  geom_boxplot(width = 0.1, alpha = 0) +
  stat_summary(fun = mean, color = "black", shape = 16, size = 0.3) +
  facet_wrap(~sex) +
  scale_fill_manual(values = c("tomato2", "slateblue2"), labels = c("Single", "Paired")) +
  scale_x_discrete(labels = c("Single", "Paired")) +
  scale_y_continuous(breaks = seq(0, 24, 2)) +
  guides(fill = "none") +
  theme_minimal() +
  theme(
    axis.ticks.x          = element_blank(),
    panel.grid.major.x    = element_blank()
  ) +
  labs(
    title = "Social Group History by Pairing Condition and Sex in Mature Rhesus",
    x     = "Pairing Condition",
    y     = "Years in Social Groups"
  )
plot_years_in_groups


# Years since removal from social groups
plot_time_since_group <- spf_mature_animals |>
  ggplot(aes(pair_category, years_since_group, fill = pair_category)) +
  geom_violin(alpha = 0.6) +
  geom_boxplot(width = 0.1, alpha = 0) +
  stat_summary(fun = mean, color = "blue4", shape = 16) +
  facet_wrap(~sex) +
  scale_fill_manual(values = c("tomato2", "slateblue2"), labels = c("Single", "Paired")) +
  scale_x_discrete(labels = c("Single", "Paired")) +
  scale_y_continuous(breaks = seq(0, 16, 2)) +
  guides(fill = "none") +
  theme_minimal() +
  theme(
    axis.ticks.x          = element_blank(),
    panel.grid.major.x    = element_blank()
  ) +
  labs(
    title = "Time Since Removal from Social Groups by Housing Condition and Sex",
    x     = "Pairing Condition",
    y     = "Years Since Removal"
  )
plot_time_since_group


# -----------------------------------------------------------------------------
# 4. Statistical models
# -----------------------------------------------------------------------------

# Descriptive summary: group history by pairing condition and sex
spf_mature_animals |>
  group_by(sex, pair_category) |>
  summarize(
    n      = n(),
    mean   = mean(years_in_group_total,   na.rm = TRUE),
    median = median(years_in_group_total, na.rm = TRUE),
    sd     = sd(years_in_group_total,     na.rm = TRUE),
    min    = min(years_in_group_total,    na.rm = TRUE),
    max    = max(years_in_group_total,    na.rm = TRUE),
    .groups = "drop"
  )


# Two-way ANOVA: effect of pairing status and sex on total group history duration
anova_paircat_sex <- aov(
  data    = spf_mature_animals,
  formula = years_in_group_total ~ pair_category * sex
)
summary(anova_paircat_sex)
model.tables(anova_paircat_sex, "means")


# Tukey HSD post-hoc pairwise comparisons
TukeyHSD(anova_paircat_sex)


# By-sex ANOVAs
anova_males   <- aov(data = filter(spf_mature_animals, sex == "Male"),
                     years_in_group_total ~ pair_category)
anova_females <- aov(data = filter(spf_mature_animals, sex == "Female"),
                     years_in_group_total ~ pair_category)

summary(anova_males)
summary(anova_females)


# t-tests by sex
t.test(data = filter(spf_mature_animals, sex == "Male"),
       years_in_group_total ~ pair_category)
t.test(data = filter(spf_mature_animals, sex == "Female"),
       years_in_group_total ~ pair_category)
