# Social Housing Patterns in Rhesus Macaques at ONPRC

**Course:** BIO 579 – Data Analysis and Visualization in R  
**Institution:** Arizona State University, Summer 2024  
**Data Source:** PRIMe database, Oregon National Primate Research Center (June 2024)

---

## Overview

This repository contains the final project scripts for BIO 579, a graduate course in data analysis and visualization in R. The project explores demographic and social housing patterns in the rhesus macaque (*Macaca mulatta*) colony at the Oregon National Primate Research Center (ONPRC), one of the largest NIH-funded nonhuman primate biomedical research centers in the US.

Using a colony snapshot from June 2024, this project examines how sex and age relate to social housing status — specifically whether animals are group housed, fully paired, in protected contact, or singly housed — and whether prior group housing history differs between paired and singly housed mature animals.

---

## Background

Social housing is a core component of primate welfare and is required under the Animal Welfare Act wherever possible. Animals in the indoor research population may be:

- **Group housed** — living in outdoor social groups of 10–250 animals
- **Paired** — fully sharing a cage with a compatible social partner
- **Protected contact** — housed adjacent to a partner with partial physical access
- **Singly housed** — no physical access to a conspecific

Single housing is sometimes unavoidable due to IACUC protocol requirements or behavioral incompatibility. Understanding what predicts successful pairing has practical implications for colony management and animal welfare.

---

## Data

Data were drawn from the **PRIMe relational database**, which contains demographic, housing, veterinary, behavioral, and research records for all animals at ONPRC.

- **N = 4,385** rhesus macaques as of June 2024
- Variables include: sex, age, weight, viral status, social housing condition, and social group history (cumulative time spent in group housing)
- Analysis focused on a subset of **mature SPF-4 animals** (adult and senior age classes), where single housing is more likely to reflect behavioral factors than experimental requirements

> ⚠️ **Note:** Raw data are not included in this repository as they are drawn from a proprietary institutional database. Animal IDs in the data files have been anonymized.

---

## Repository Structure

```
├── R/
│   ├── 01_data_processing.R    # Data loading, joining, and subsetting
│   └── 02_plots_and_models.R   # Visualizations and statistical analyses
├── figures/                    # Output plots
├── data/                       # Data directory (not included — see above)
└── README.md
```

---

## Methods

- Descriptive visualization of colony demographics by sex and age class
- Comparison of group housing history between paired and singly housed mature animals
- **Two-way ANOVA** testing effects of pairing status and sex on group history duration
- **Tukey HSD post-hoc test** for pairwise comparisons

---

## Key Findings

- Singly housed animals are overrepresented in older age classes, particularly among males — consistent with increased aggression and reduced social flexibility after puberty in this despotic species
- Females had significantly longer group housing histories on average than males, regardless of pairing status
- Paired and singly housed animals did not differ significantly in group history duration, suggesting that time in social groups alone is not a strong predictor of pairing outcome
- Significant pairwise differences were found between single females and both male pairing categories (Tukey HSD, p < 0.05)

---

## Selected Figures

**Colony composition by social housing condition and sex**
![Count by housing condition](figures/plot_count_by_housing.png)

**Pairing condition by age class in SPF-4 rhesus, by sex**
![Pairing condition by age class](figures/plot_pct_ageclass_paircat.png)

**Social group history by pairing condition and sex in mature animals**
![Years in social groups](figures/plot_years_in_groups.png)

**Weight by age and sex**
![Weight by age and sex](figures/plot_wt_by_age_by_sex.png)

**Birth month distribution**
![Birth months](figures/plot_birth_months.png)

**Caged animals by viral status and pairing condition**
![Viral status](figures/plot_count_caged_viral_status.png)

---

## Tools and Packages

- **R**
- `tidyverse` — data manipulation and visualization (ggplot2, dplyr)
- `stats` — ANOVA and Tukey HSD

---

## Author

Isabel Bernstein  
M.S. Computational Life Sciences, Arizona State University (2025)  
[github.com/irbernstein](https://github.com/irbernstein)
