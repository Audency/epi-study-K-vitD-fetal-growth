<div align="center">

# Maternal 25(OH)D, Foetal Growth and Adiposity

### The Araraquara Cohort Study

**British Journal of Nutrition** | GEE Longitudinal Analysis

[![R](https://img.shields.io/badge/R-4.5.1-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![GEE](https://img.shields.io/badge/Method-GEE%20(AR1)-green)](https://cran.r-project.org/package=geepack)
[![Status](https://img.shields.io/badge/Status-Revision%201-orange)]()
[![STROBE](https://img.shields.io/badge/Reporting-STROBE-blue)](https://www.strobe-statement.org/)

</div>

---

## Overview

This repository contains the statistical analysis code for a **prospective cohort study** evaluating the association between maternal serum 25-hydroxyvitamin D [25(OH)D] concentrations and foetal biometry and adiposity across three gestational periods.

**Study population:** 330 pregnant women from the Araraquara Cohort Study, Brazil (2022-2024), evaluated at gestational ages $\leq$19, 20-28, and $\geq$30 weeks.

---

## Key Findings

### Adjusted GEE models: 25(OH)D and foetal outcomes

| Outcome | $\beta$ | 95% CI | P-value |
|:--------|--------:|:------:|--------:|
| **Femur length (cm)** | 0.012 | 0.007, 0.017 | <0.001 |
| **Abdominal circumference (cm)** | 0.047 | 0.022, 0.071 | <0.001 |
| **Head circumference (cm)** | 0.056 | 0.035, 0.077 | <0.001 |
| **Biparietal diameter (cm)** | 0.011 | 0.003, 0.019 | 0.006 |
| **Estimated foetal weight (g)** | 6.24 | 3.81, 8.67 | <0.001 |
| Abdominal subcutaneous thickness (mm) | 0.000 | -0.002, 0.003 | 0.795 |
| **Thigh subcutaneous area - Total (cm3)** | 0.015 | 0.003, 0.027 | 0.013 |
| **Thigh subcutaneous area - Muscle (cm3)** | 0.010 | 0.003, 0.018 | 0.005 |
| Thigh subcutaneous area - Fat (cm3) | 0.005 | -0.001, 0.010 | 0.119 |
| **Arm subcutaneous area - Muscle (cm3)** | 0.005 | 0.001, 0.008 | 0.009 |
| Arm subcutaneous area - Fat (cm3) | 0.005 | -0.007, 0.017 | 0.455 |

> All biometric parameters remained significantly associated with maternal 25(OH)D after adjustment for 13 confounders. Bold rows indicate P < 0.05.

---

## Supplementary Figures

### Residual Diagnostics (Adjusted GEE Model - Head Circumference)

<div align="center">
<img src="outputs/figures/SuppFig_residual_diagnostics.png" width="700"/>
</div>

> **(a)** Residuals vs fitted values; **(b)** Normal Q-Q plot; **(c)** Distribution of Pearson residuals; **(d)** Scale-location plot. All panels indicate adequate model fit.

---

### Spearman Correlations: 25(OH)D and Foetal Biometry

<div align="center">
<img src="outputs/figures/SuppFig2a_correlation_vitD_fetal_growth.png" width="700"/>
</div>

> Spearman rank correlations between maternal 25(OH)D concentrations and foetal biometric parameters across the three gestational periods.

---

### Spearman Correlations: 25(OH)D and Foetal Adiposity

<div align="center">
<img src="outputs/figures/SuppFig2b_correlation_vitD_fetal_adiposity.png" width="700"/>
</div>

> Spearman rank correlations between maternal 25(OH)D concentrations and foetal adiposity measures (2nd and 3rd trimesters).

---

## Methods

### Study Design

```
Prospective cohort study (Araraquara Cohort, Brazil)
   448 women enrolled (Aug 2022 - Aug 2024)
    39 excluded (pre-existing conditions)
   119 lost to follow-up
   330 included in final analysis
```

### Statistical Approach

- **Generalised Estimating Equations (GEE)** with first-order autoregressive (AR1) correlation structure
- **Gaussian family** for continuous foetal outcomes
- **13 covariates** selected via Directed Acyclic Graph (DAG):
  - Age, education, parity, vitamin-mineral supplements
  - Pre-pregnancy BMI, per capita income, people per room
  - Alcohol, smoking, physical activity
  - Gestational diabetes, gestational hypertension, LDL-cholesterol

### Sensitivity Analyses

| Analysis | Result |
|----------|--------|
| Reduced model (without sparse covariates) | Consistent |
| Further adjustment for season of blood collection | Consistent |
| Multicollinearity diagnostics (VIF) | All VIF < 2.0 |
| Interaction with vitamin-mineral supplementation | HC (P=0.040), BPD (P=0.029), AMA (P=0.039) |

---

## Repository Structure

```
.
├── R/
│   └── analysis_revision1.R          # Main analysis script
├── outputs/
│   ├── figures/
│   │   ├── SuppFig_residual_diagnostics.png
│   │   ├── SuppFig2a_correlation_vitD_fetal_growth.png
│   │   └── SuppFig2b_correlation_vitD_fetal_adiposity.png
│   └── tables/
│       ├── Table1_maternal_characteristics.docx
│       ├── Table2_fetal_growth_adiposity.docx
│       ├── Table3_maternal_by_vitD.docx
│       ├── Table4_fetal_by_vitD.docx
│       ├── Table5_GEE_results.xlsx
│       ├── SuppTable1_GEE_interaction.xlsx
│       ├── SuppTable_VIF_diagnostics.xlsx
│       ├── SuppTable_sensitivity_reduced_model.xlsx
│       └── SuppTable_sensitivity_season.xlsx
├── docs/
│   ├── Relatorio_Revisao1_COMPLETO_v2.docx
│   └── RELATORIO_RESULTADOS_REVISAO1_v2.md
└── README.md
```

> **Note:** The dataset is not included in this repository due to participant confidentiality. Data access requests should be directed to the study investigators.

---

## Requirements

```r
# R packages
install.packages(c(
  "tidyverse", "geepack", "broom", "readxl",
  "gtsummary", "flextable", "GGally", "patchwork",
  "writexl", "car", "gt"
))
```

---

## Authors

| Author | Affiliation |
|--------|-------------|
| Isabel Aires | University of Sao Paulo, School of Public Health |
| **Audencio Victor** | London School of Hygiene & Tropical Medicine |
| Francilany Martins | University of Sao Paulo, School of Public Health |
| Tamiris Ramos-Silva | University of Sao Paulo, School of Public Health |
| Natalia Pinheiro-Castro | University of Sao Paulo, School of Public Health |
| Liania Luzia | University of Sao Paulo, School of Public Health |
| Patricia Rondo | University of Sao Paulo, School of Public Health |

---

## Citation

> Aires, I., Victor, A., Martins, F., Ramos-Silva, T., Pinheiro-Castro, N., Luzia, L., & Rondo, P. (2026). The impact of maternal 25(OH)D on foetal growth and adiposity: The Araraquara Cohort Study. *British Journal of Nutrition* (Under Revision).

---

<div align="center">

**Keywords:** vitamin D, foetal growth, adiposity, GEE, head circumference, ultrasound, pregnancy, cohort study

</div>
